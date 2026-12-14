-- Lesson plans (Melissa Miller's Week 7 form). Before each class where the
-- intern presents, they submit a written plan at least 24 hours ahead; the
-- mentor evaluates it against a fixed checklist and decides: approved,
-- approved with changes, or revise and resubmit. The intern leads only an
-- approved plan.
--   floor_weeks.lesson_plans  which weeks show the lesson plan form.
--   lesson_plans              one row per planned class. The intern owns the
--                             plan fields, the mentor owns the review fields;
--                             a trigger keeps each side out of the other's.

alter table public.floor_weeks add column if not exists lesson_plans boolean not null default false;

create table public.lesson_plans (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  week_n int not null references public.weeks (n) on delete cascade,
  class_at timestamptz not null,
  plan jsonb not null default '{}'::jsonb,
  status text not null default 'submitted' check (status in ('submitted', 'approved', 'changes', 'revise')),
  submitted_at timestamptz not null default now(),
  reviewer uuid references public.profiles (id) on delete set null,
  checks text[] not null default '{}',
  strong text not null default '',
  change text not null default '',
  reviewed_at timestamptz,
  created_at timestamptz not null default now()
);
create index lesson_plans_user_week on public.lesson_plans (user_id, week_n, class_at);
alter table public.lesson_plans enable row level security;

create or replace function public.lesson_plans_on(w int) returns boolean
language sql stable security definer set search_path = public as $$
  select coalesce((select f.lesson_plans from public.floor_weeks f where f.week_n = w), false)
$$;

-- Each side may only write its own fields. An intern's edit is a
-- resubmission; a mentor's edit is a review.
create or replace function public.lesson_plans_guard() returns trigger
language plpgsql set search_path = public as $$
begin
  if public.is_staff() and tg_op = 'UPDATE' then
    new.user_id := old.user_id; new.week_n := old.week_n; new.class_at := old.class_at;
    new.plan := old.plan; new.submitted_at := old.submitted_at; new.created_at := old.created_at;
    if new.status not in ('approved', 'changes', 'revise') then
      raise exception 'a review must approve, approve with changes, or ask for a revision';
    end if;
    new.reviewer := auth.uid();
    new.reviewed_at := now();
  else
    if tg_op = 'UPDATE' then
      new.user_id := old.user_id; new.week_n := old.week_n; new.created_at := old.created_at;
      new.reviewer := old.reviewer; new.checks := old.checks; new.strong := old.strong;
      new.change := old.change; new.reviewed_at := old.reviewed_at;
    else
      new.reviewer := null; new.checks := '{}'; new.strong := ''; new.change := ''; new.reviewed_at := null;
      new.created_at := now();
    end if;
    new.status := 'submitted';
    new.submitted_at := now();
  end if;
  return new;
end $$;
create trigger lesson_plans_guard before insert or update on public.lesson_plans
  for each row execute function public.lesson_plans_guard();

create policy lesson_plans_select on public.lesson_plans for select using (user_id = auth.uid() or public.is_staff());
create policy lesson_plans_insert on public.lesson_plans for insert with check (
  user_id = auth.uid() and public.week_open_for(auth.uid(), week_n) and public.lesson_plans_on(week_n)
);
-- The intern can edit and resubmit until the plan is approved.
create policy lesson_plans_update_own on public.lesson_plans for update
  using (user_id = auth.uid() and status in ('submitted', 'revise') and public.week_open_for(auth.uid(), week_n))
  with check (user_id = auth.uid() and public.week_open_for(auth.uid(), week_n));
create policy lesson_plans_review on public.lesson_plans for update
  using (public.is_staff() and user_id <> auth.uid() and public.week_open_for(user_id, week_n))
  with check (public.is_staff() and user_id <> auth.uid() and public.week_open_for(user_id, week_n));
-- The intern can withdraw a plan nobody has reviewed yet.
create policy lesson_plans_delete_own on public.lesson_plans for delete
  using (user_id = auth.uid() and status = 'submitted' and reviewed_at is null and public.week_open_for(auth.uid(), week_n));

grant select, insert, update, delete on public.lesson_plans to authenticated;

-- floor_week_info now also says whether the week has lesson plans.
drop function if exists public.floor_week_info(int);
create function public.floor_week_info(w int)
returns table (theme text, self_assessment boolean, eval_title text, eval_note text, lesson_plans boolean)
language sql stable security definer set search_path = public as $$
  select f.theme, f.self_assessment, f.eval_title, f.eval_note, f.lesson_plans from public.floor_weeks f
  where f.week_n = w and (public.is_staff() or (public.my_role() = 'intern' and w <= public.current_week(auth.uid())))
$$;
revoke execute on function public.floor_week_info(int) from public;
grant execute on function public.floor_week_info(int) to authenticated;
revoke execute on function public.lesson_plans_on(int) from public;
grant execute on function public.lesson_plans_on(int) to authenticated;
