-- The floor track (Melissa Miller's Weeks 1-6 practicum) and the mentor's side
-- of BaseCamp.
--   floor_weeks          per-week floor theme, the mentor guide (staff only),
--                        and whether the intern self-assesses that week.
--   floor_checklist_items  what the mentor checks after each floor day.
--   floor_reviews        the mentor's review of one floor day: items checked,
--                        a 1-3 rating, one thing done well, one to work on.
--                        The intern sees it straight away.
--   eval_items           the week's end-of-week competencies.
--   week_evaluations     the mentor's end-of-week ratings (Needs development /
--                        Developing / Demonstrated), and in a self-assessment
--                        week the intern's own ratings. The intern sees the
--                        mentor's ratings once the week is signed off, so the
--                        self-assessment comes first.
-- A week with evaluation items can't be signed off until the mentor has
-- recorded the evaluation.

alter table public.tasks add column if not exists floor_day smallint check (floor_day between 1 and 3);

create table public.floor_weeks (
  week_n int primary key references public.weeks (n) on delete cascade,
  theme text not null default '',
  mentor_guide text not null default '',
  self_assessment boolean not null default false,
  eval_title text not null default 'End-of-week evaluation',
  eval_note text not null default '',
  updated_at timestamptz not null default now()
);

create table public.floor_checklist_items (
  id uuid primary key default gen_random_uuid(),
  week_n int not null references public.weeks (n) on delete cascade,
  sort int not null default 0,
  section text not null default '',
  label text not null
);
create index floor_checklist_week_idx on public.floor_checklist_items (week_n, sort);

create table public.floor_reviews (
  user_id uuid not null references public.profiles (id) on delete cascade,
  week_n int not null references public.weeks (n) on delete cascade,
  day smallint not null check (day between 1 and 3),
  reviewer uuid not null references public.profiles (id),
  checked uuid[] not null default '{}',
  rating smallint check (rating between 1 and 3),
  done_well text not null default '',
  work_on text not null default '',
  notes text not null default '',
  updated_at timestamptz not null default now(),
  primary key (user_id, week_n, day)
);

create table public.eval_items (
  id uuid primary key default gen_random_uuid(),
  week_n int not null references public.weeks (n) on delete cascade,
  sort int not null default 0,
  label text not null,
  detail text not null default ''
);
create index eval_items_week_idx on public.eval_items (week_n, sort);

create table public.week_evaluations (
  user_id uuid not null references public.profiles (id) on delete cascade,
  week_n int not null references public.weeks (n) on delete cascade,
  kind text not null check (kind in ('mentor', 'self')),
  author uuid not null references public.profiles (id),
  ratings jsonb not null default '{}'::jsonb,
  strengths text not null default '',
  develop text not null default '',
  next_focus text not null default '',
  updated_at timestamptz not null default now(),
  primary key (user_id, week_n, kind)
);

-- Is this intern's week still open (unlocked and not signed off)?
create or replace function public.week_open_for(uid uuid, w int) returns boolean
language sql stable security definer set search_path = public as $$
  select w <= public.current_week(uid)
    and not exists (select 1 from public.week_signoffs s where s.user_id = uid and s.week_n = w)
    and exists (select 1 from public.profiles p where p.id = uid and p.role = 'intern')
$$;

-- Has the mentor recorded the end-of-week evaluation (when the week has one)?
create or replace function public.week_evaluated(uid uuid, w int) returns boolean
language sql stable security definer set search_path = public as $$
  select not exists (select 1 from public.eval_items i where i.week_n = w)
    or exists (select 1 from public.week_evaluations e where e.user_id = uid and e.week_n = w and e.kind = 'mentor')
$$;

-- Does this week ask the intern for a self-assessment? (Interns can't read
-- floor_weeks itself, which holds the mentor guide.)
create or replace function public.week_self_assessment(w int) returns boolean
language sql stable security definer set search_path = public as $$
  select coalesce((select f.self_assessment from public.floor_weeks f where f.week_n = w), false)
$$;

alter table public.floor_weeks enable row level security;
alter table public.floor_checklist_items enable row level security;
alter table public.floor_reviews enable row level security;
alter table public.eval_items enable row level security;
alter table public.week_evaluations enable row level security;

-- The mentor guide is for staff. Interns never read floor_weeks directly; the
-- app tells them the theme and whether they self-assess through floor_week_info().
create policy floor_weeks_select on public.floor_weeks for select using (public.is_staff());
create policy floor_weeks_admin on public.floor_weeks for all using (public.is_admin()) with check (public.is_admin());

create or replace function public.floor_week_info(w int)
returns table (theme text, self_assessment boolean, eval_title text, eval_note text)
language sql stable security definer set search_path = public as $$
  select f.theme, f.self_assessment, f.eval_title, f.eval_note from public.floor_weeks f
  where f.week_n = w and (public.is_staff() or (public.my_role() = 'intern' and w <= public.current_week(auth.uid())))
$$;

-- Checklist and evaluation items: staff, and interns for weeks they've unlocked.
create policy floor_items_select on public.floor_checklist_items for select using (
  public.is_staff() or (public.my_role() = 'intern' and week_n <= public.current_week(auth.uid()))
);
create policy floor_items_admin on public.floor_checklist_items for all using (public.is_admin()) with check (public.is_admin());
create policy eval_items_select on public.eval_items for select using (
  public.is_staff() or (public.my_role() = 'intern' and week_n <= public.current_week(auth.uid()))
);
create policy eval_items_admin on public.eval_items for all using (public.is_admin()) with check (public.is_admin());

-- Floor reviews: staff write them for an intern's open week; the intern reads their own.
create policy floor_reviews_select on public.floor_reviews for select using (user_id = auth.uid() or public.is_staff());
create policy floor_reviews_insert on public.floor_reviews for insert with check (
  public.is_staff() and reviewer = auth.uid() and user_id <> auth.uid() and public.week_open_for(user_id, week_n)
);
create policy floor_reviews_update on public.floor_reviews for update
  using (public.is_staff() and public.week_open_for(user_id, week_n))
  with check (public.is_staff() and reviewer = auth.uid() and user_id <> auth.uid() and public.week_open_for(user_id, week_n));
create policy floor_reviews_delete on public.floor_reviews for delete using (public.is_staff() and public.week_open_for(user_id, week_n));

-- Evaluations. The mentor's: staff, open week. The intern's self-assessment:
-- their own open week, only where the week asks for one. The intern sees the
-- mentor's ratings once the week is signed off.
create policy week_eval_select on public.week_evaluations for select using (
  public.is_staff()
  or (user_id = auth.uid() and kind = 'self')
  or (user_id = auth.uid() and kind = 'mentor' and exists (select 1 from public.week_signoffs s where s.user_id = auth.uid() and s.week_n = week_evaluations.week_n))
);
create policy week_eval_insert on public.week_evaluations for insert with check (
  author = auth.uid() and public.week_open_for(user_id, week_n) and (
    (kind = 'mentor' and public.is_staff() and user_id <> auth.uid())
    or (kind = 'self' and user_id = auth.uid() and public.week_self_assessment(week_n))
  )
);
create policy week_eval_update on public.week_evaluations for update
  using (public.week_open_for(user_id, week_n) and ((kind = 'mentor' and public.is_staff()) or (kind = 'self' and user_id = auth.uid())))
  with check (author = auth.uid() and public.week_open_for(user_id, week_n) and (
    (kind = 'mentor' and public.is_staff() and user_id <> auth.uid())
    or (kind = 'self' and user_id = auth.uid())
  ));

-- A week with an evaluation can't be signed off until the mentor has done it.
drop policy signoff_insert on public.week_signoffs;
create policy signoff_insert on public.week_signoffs for insert
  with check (
    public.is_staff()
    and signed_by = auth.uid()
    and week_n = public.current_week(user_id)
    and exists (select 1 from public.profiles p where p.id = user_id and p.role = 'intern')
    and public.week_quizzes_cleared(user_id, week_n)
    and public.week_evaluated(user_id, week_n)
  );

revoke execute on function public.floor_week_info(int) from public;
grant execute on function public.floor_week_info(int) to authenticated;
