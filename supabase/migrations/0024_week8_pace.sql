-- Week 8 on Melissa Miller's pace: the intern adds the specific warm-up to the
-- general warm-up (both from an approved lesson plan) and keeps the briefing.
-- Coached segments start in Week 9. The checkpoint scores the warm-ups, not a
-- coached block. Lesson plans are switched on for the week. Safe to re-run.
begin;

update public.weeks set summary = $q$Week 8 is the halfway point of the Presenter phase and the first formal checkpoint. Your mentor and Morrill will review your film, your records, and how you handle feedback. On the floor, you add the specific warm-up to the general warm-up, each from a lesson plan your mentor approves, and you keep delivering the briefing. Coached segments start in Week 9. The lessons this week are about the things the checkpoint looks at most closely.$q$, updated_at = now() where n = 8;

update public.tasks set details = $q$Lead the general and specific warm-up every day from a lesson plan your mentor approves, and keep delivering the briefing. Coached segments start in Week 9.$q$
  where week_n = 8 and title = 'On the floor this week';
update public.tasks set details = $q$Your filmed general and specific warm-up for the checkpoint. Self-review first.$q$
  where week_n = 8 and kind = 'film' and title = 'Filmed rep';

update public.tasks set details = replace(details, $q$Offer every scaled option today as a choice or a plan$q$, $q$In your briefing, offer each mentor-approved scaled option as a choice or a plan$q$),
  body = replace(body, $q$**On the floor today:** Offer every scaled option today as a choice or a plan, never as "just do this instead."$q$, $q$**On the floor today:** In your briefing, offer each mentor-approved scaled option as a choice or a plan, never as "just do this instead."$q$)
  where week_n = 8 and title = 'Tuesday: Scaling as service';

update public.tasks set body = replace(body, $q$Then deliver the same segment again, clean, and film it.$q$, $q$Then deliver the same warm-up instructions again, clean, and film them.$q$)
  where week_n = 8 and title = 'Wednesday: Hearing yourself';

update public.tasks set body = replace(body, $q$Is there a note for every segment you coached?$q$, $q$Is there a note for every member you worked with?$q$)
  where week_n = 8 and title = 'Thursday: Your records are film too';

update public.tasks set body = replace(body, $q$- your filmed warm-up and coached block, scored against the rubric$q$, $q$- your filmed general and specific warm-up, scored against the rubric$q$)
  where week_n = 8 and title = 'Friday: Halfway';

update public.tasks set body = replace(body, $q$- **Warm-up and block delivery.** Scored film and floor observation$q$, $q$- **Warm-up delivery.** Scored film and floor observation of your general and specific warm-up$q$)
  where week_n = 8 and title = 'Week 8 checkpoint with your mentor and Morrill';

insert into public.floor_weeks (week_n, theme, lesson_plans) values (8, 'The general and specific warm-up', true)
  on conflict (week_n) do update set lesson_plans = true, updated_at = now();

do $$
begin
  if exists (select 1 from public.tasks where week_n = 8 and (details ilike '%coached block%' or body ilike '%coached block%' or body ilike '%block delivery%' or body ilike '%every segment you coached%' or body ilike '%same segment again%' or body ilike '%Offer every scaled option today%'))
     or not (select lesson_plans from public.floor_weeks where week_n = 8) then
    raise exception 'week 8 pace edits did not apply';
  end if;
end $$;
commit;
