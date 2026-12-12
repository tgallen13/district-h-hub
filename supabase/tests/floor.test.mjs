// Tests for the floor track's mentor side: mentor guides stay with staff,
// mentors review an intern's open floor days, end-of-week evaluations gate
// the sign-off, and the Week 6 self-assessment comes before the intern sees
// the mentor's ratings.
// Run: node supabase/tests/floor.test.mjs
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
for (const f of ['0001_basecamp', '0005_path', '0016_quizzes', '0020_floor']) await db.exec(readFileSync(new URL(`../migrations/${f}.sql`, import.meta.url), 'utf8'));
await db.exec(`
  grant all on all tables in schema public to authenticated;
  grant execute on all functions in schema public to authenticated;
  grant execute on all functions in schema auth to authenticated;
`);

const A = '00000000-0000-0000-0000-00000000000a', C = '00000000-0000-0000-0000-00000000000c',
  I = '00000000-0000-0000-0000-000000000001', J = '00000000-0000-0000-0000-000000000002';
await db.exec(`
  insert into auth.users values ('${A}'),('${C}'),('${I}'),('${J}');
  insert into public.profiles (id,email,role) values ('${A}','a@x','admin'),('${C}','c@x','coach'),('${I}','i@x','intern'),('${J}','j@x','intern');
  insert into public.floor_weeks (week_n, theme, mentor_guide, self_assessment) values (1,'Shadow','Mentor only text',false),(2,'Names','Guide 2',true);
  insert into public.floor_checklist_items (week_n, sort, section, label) values (1,1,'Before','Arrived early'),(1,2,'Before','Phone away');
  insert into public.eval_items (week_n, sort, label) values (1,1,'Professionalism'),(1,2,'Curiosity'),(2,1,'Names');
`);
const id = async (sql) => (await db.query(sql)).rows[0].id;
const E1 = await id(`select id from public.eval_items where label='Professionalism'`);
const K1 = await id(`select id from public.floor_checklist_items where label='Arrived early'`);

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
r = await as(I, `select count(*) c from public.floor_weeks`);
check('intern cannot read mentor guides', c(r) === 0, r);
r = await as(C, `select mentor_guide from public.floor_weeks where week_n=1`);
check('coach reads the mentor guide', r.ok && r.rows[0]?.mentor_guide === 'Mentor only text', r);
r = await as(I, `select * from public.floor_week_info(1)`);
check('intern gets the week theme without the guide', r.ok && r.rows[0]?.theme === 'Shadow' && !('mentor_guide' in r.rows[0]), r);
r = await as(I, `select * from public.floor_week_info(2)`);
check('intern gets nothing for a locked week', r.ok && r.rows.length === 0, r);
r = await as(I, `select count(*) c from public.eval_items`);
check('intern sees evaluation items for unlocked weeks only', c(r) === 2, r);

r = await as(C, `insert into public.floor_reviews (user_id, week_n, day, reviewer, checked, rating, done_well, work_on) values ('${I}',1,1,'${C}','{${K1}}',2,'Greeted everyone by name','Scan the whole floor')`);
check('mentor reviews floor day 1', r.ok, r);
r = await as(I, `select rating, done_well from public.floor_reviews where user_id='${I}'`);
check('intern sees the review right away', r.ok && r.rows[0]?.rating === 2, r);
r = await as(J, `select count(*) c from public.floor_reviews`);
check('another intern cannot see it', c(r) === 0, r);
r = await as(I, `insert into public.floor_reviews (user_id, week_n, day, reviewer, rating) values ('${I}',1,2,'${I}',3)`);
check('intern cannot review themselves', !r.ok, r);
r = await as(C, `insert into public.floor_reviews (user_id, week_n, day, reviewer, rating) values ('${I}',2,1,'${C}',3)`);
check('mentor cannot review a locked week', !r.ok, r);
r = await as(C, `update public.floor_reviews set rating=3 where user_id='${I}' and week_n=1 and day=1`);
check('mentor can revise a review in the open week', r.ok && r.n === 1, r);

r = await as(C, `insert into public.week_signoffs (user_id, week_n, signed_by) values ('${I}',1,'${C}')`);
check('week cannot be signed off without the evaluation', !r.ok, r);
r = await as(I, `insert into public.week_evaluations (user_id, week_n, kind, author, ratings) values ('${I}',1,'self','${I}','{}')`);
check('no self-assessment in a week that does not ask for one', !r.ok, r);
r = await as(I, `insert into public.week_evaluations (user_id, week_n, kind, author, ratings) values ('${I}',1,'mentor','${I}','{}')`);
check('intern cannot write the mentor evaluation', !r.ok, r);
r = await as(C, `insert into public.week_evaluations (user_id, week_n, kind, author, ratings, strengths, next_focus) values ('${I}',1,'mentor','${C}','{"${E1}":3}','Curious','Names')`);
check('mentor records the evaluation', r.ok, r);
r = await as(I, `select count(*) c from public.week_evaluations where kind='mentor'`);
check('intern does not see mentor ratings before sign-off', c(r) === 0, r);
r = await as(C, `insert into public.week_signoffs (user_id, week_n, signed_by) values ('${I}',1,'${C}')`);
check('week signs off once evaluated', r.ok, r);
r = await as(I, `select ratings from public.week_evaluations where kind='mentor' and week_n=1`);
check('intern sees mentor ratings after sign-off', r.ok && r.rows[0]?.ratings?.[E1] === 3, r);
r = await as(C, `update public.floor_reviews set rating=1 where user_id='${I}' and week_n=1`);
check('reviews lock after sign-off', r.ok && r.n === 0, r);

r = await as(I, `insert into public.week_evaluations (user_id, week_n, kind, author, ratings, strengths) values ('${I}',2,'self','${I}','{}','Listening')`);
check('intern self-assesses in a self-assessment week', r.ok, r);
r = await as(C, `select count(*) c from public.week_evaluations where kind='self' and user_id='${I}'`);
check('mentor reads the self-assessment', c(r) === 1, r);
r = await as(J, `select count(*) c from public.week_evaluations`);
check('another intern sees no evaluations', c(r) === 0, r);
r = await as(I, `insert into public.week_evaluations (user_id, week_n, kind, author, ratings) values ('${J}',1,'self','${I}','{}')`);
check('intern cannot self-assess for someone else', !r.ok, r);
r = await as(C, `insert into public.week_signoffs (user_id, week_n, signed_by) values ('${I}',2,'${C}')`);
check('week 2 still needs the mentor evaluation', !r.ok, r);
r = await as(C, `insert into public.week_signoffs (user_id, week_n, signed_by) values ('${J}',1,'${C}')`);
check('week 1 for another intern stays blocked until evaluated', !r.ok, r);

console.log(`\n${pass} passed, ${fail} failed`);
process.exit(fail ? 1 : 0);
