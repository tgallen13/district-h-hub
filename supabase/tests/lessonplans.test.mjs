// Tests for lesson plans: the intern submits and resubmits, the mentor reviews,
// and neither side can write the other's fields.
// Run: node supabase/tests/lessonplans.test.mjs
import { PGlite } from '@electric-sql/pglite';
import { readFileSync } from 'fs';

const db = new PGlite();
await db.exec(`
  create schema auth;
  create table auth.users (id uuid primary key);
  create function auth.uid() returns uuid language sql stable as $$ select nullif(current_setting('request.uid', true), '')::uuid $$;
  create role authenticated nologin;
  grant usage on schema public, auth to authenticated;
`);
for (const f of ['0001_basecamp', '0005_path', '0016_quizzes', '0020_floor', '0022_lesson_plans']) await db.exec(readFileSync(new URL(`../migrations/${f}.sql`, import.meta.url), 'utf8'));
await db.exec(`
  grant all on all tables in schema public to authenticated;
  grant execute on all functions in schema public to authenticated;
  grant execute on all functions in schema auth to authenticated;
`);

const C = '00000000-0000-0000-0000-00000000000c', I = '00000000-0000-0000-0000-000000000001', J = '00000000-0000-0000-0000-000000000002';
await db.exec(`
  insert into auth.users values ('${C}'),('${I}'),('${J}');
  insert into public.profiles (id,email,role) values ('${C}','c@x','coach'),('${I}','i@x','intern'),('${J}','j@x','intern');
  insert into public.floor_weeks (week_n, theme, lesson_plans) values (1,'Warm-ups',true),(2,'Next',false);
`);

let pass = 0, fail = 0;
async function as(uid, sql) {
  await db.exec(`reset role; select set_config('request.uid', '${uid}', false); set role authenticated;`);
  try { const r = await db.query(sql); return { ok: true, rows: r.rows, n: r.affectedRows }; }
  catch (e) { return { ok: false, err: e.message }; }
  finally { await db.exec('reset role;'); }
}
function check(name, cond, info) { if (cond) { pass++; console.log('PASS', name); } else { fail++; console.log('FAIL', name, JSON.stringify(info)); } }
const c = (r) => (r.ok ? Number(r.rows[0].c) : -1);

let r;
r = await as(I, `select lesson_plans from public.floor_week_info(1)`);
check('floor_week_info says the week has lesson plans', r.ok && r.rows[0]?.lesson_plans === true, r);
r = await as(I, `insert into public.lesson_plans (user_id, week_n, class_at, plan, status, strong, reviewer) values ('${I}',1,now() + interval '2 days','{"workout":"Fran"}','approved','self-praise','${I}') returning id, status, strong, reviewer`);
check('intern submits a plan; review fields are reset', r.ok && r.rows[0].status === 'submitted' && r.rows[0].strong === '' && r.rows[0].reviewer === null, r);
const P = r.rows?.[0]?.id;
r = await as(I, `insert into public.lesson_plans (user_id, week_n, class_at) values ('${I}',2,now())`);
check('no lesson plans in a week without them', !r.ok, r);
r = await as(I, `insert into public.lesson_plans (user_id, week_n, class_at) values ('${J}',1,now())`);
check('intern cannot submit for someone else', !r.ok, r);
r = await as(J, `select count(*) c from public.lesson_plans`);
check('another intern cannot see it', c(r) === 0, r);

r = await as(C, `update public.lesson_plans set status='revise', change='Add a demo for each movement', checks='{early,order}', plan='{"workout":"hacked"}' where id='${P}' returning status, reviewer, plan`);
check('mentor reviews; plan fields stay the intern\'s', r.ok && r.rows[0].status === 'revise' && r.rows[0].reviewer === C && r.rows[0].plan.workout === 'Fran', r);
r = await as(C, `update public.lesson_plans set status='submitted' where id='${P}'`);
check('a review must decide', !r.ok, r);
r = await as(I, `update public.lesson_plans set plan='{"workout":"Fran, with demos"}', change='', status='approved' where id='${P}' returning status, change, reviewed_at`);
check('intern resubmits; mentor feedback kept, status back to submitted', r.ok && r.rows[0].status === 'submitted' && r.rows[0].change === 'Add a demo for each movement' && r.rows[0].reviewed_at, r);
r = await as(I, `delete from public.lesson_plans where id='${P}'`);
check('intern cannot withdraw a plan that has been reviewed', r.ok && r.n === 0, r);
r = await as(C, `update public.lesson_plans set status='approved', strong='Clear order' where id='${P}' returning status`);
check('mentor approves', r.ok && r.rows[0].status === 'approved', r);
r = await as(I, `update public.lesson_plans set plan='{"workout":"changed"}' where id='${P}'`);
check('approved plans are locked for the intern', r.ok && r.n === 0, r);

r = await as(I, `insert into public.lesson_plans (user_id, week_n, class_at) values ('${I}',1,now() + interval '3 days') returning id`);
const Q = r.rows?.[0]?.id;
r = await as(I, `delete from public.lesson_plans where id='${Q}'`);
check('intern can withdraw an unreviewed plan', r.ok && r.n === 1, r);
r = await as(I, `insert into public.lesson_plans (user_id, week_n, class_at) values ('${I}',1,now()) returning id`);
const R = r.rows?.[0]?.id;
r = await as(I, `update public.lesson_plans set status='approved' where id='${R}' returning status`);
check('intern cannot approve their own plan', r.ok && r.rows[0]?.status === 'submitted', r);

await db.exec(`insert into public.eval_items (week_n, sort, label) values (1,1,'x'); insert into public.week_evaluations (user_id, week_n, kind, author, ratings) values ('${I}',1,'mentor','${C}','{}'); insert into public.week_signoffs (user_id, week_n, signed_by) values ('${I}',1,'${C}');`);
r = await as(C, `update public.lesson_plans set status='approved' where id='${R}'`);
check('plans lock for the mentor after sign-off', r.ok && r.n === 0, r);
r = await as(I, `insert into public.lesson_plans (user_id, week_n, class_at) values ('${I}',1,now())`);
check('no new plans after sign-off', !r.ok, r);
r = await as(C, `select count(*) c from public.lesson_plans where user_id='${I}'`);
check('mentor still reads them after sign-off', c(r) === 2, r);

console.log(`\n${pass} passed, ${fail} failed`);
process.exit(fail ? 1 : 0);
