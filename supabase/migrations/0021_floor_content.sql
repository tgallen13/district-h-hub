-- Melissa Miller's Weeks 1-6 floor practicum, integrated into BaseCamp.
-- Intern side: the week's floor plan (replaces "On the floor this week"),
-- a floor guide with a lesson check, three floor days with reflections, and
-- an end-of-week reflection. Mentor side: the mentor guide, the after-each-day
-- checklist, and the end-of-week evaluation. Also moves Weeks 3-7 to her pace:
-- no coaching of movement through Week 6, briefings in Weeks 5-6, first
-- warm-ups in Week 7. Safe to re-run: it replaces what it created.
begin;

-- Week 1: Shadow and immersion
update public.tasks set sort = sort + 20 where week_n = 1 and sort between 6 and 19 and floor_day is null and title <> 'On the floor this week' and title not like 'Floor guide:%' and title <> 'End-of-week reflection';
delete from public.tasks where week_n = 1 and (floor_day is not null or title like 'Floor guide:%' or title = 'End-of-week reflection');
update public.tasks set title = $q$On the floor this week$q$, details = $q$Three days of shadowing: learn the environment, the culture and the people before you coach in it.$q$, body = $q$Learn the environment before you learn to coach in it.

Before you can coach people well, you need to understand the environment, the culture and the people you're stepping into. Week 1 is strictly shadowing. Your job is to observe, listen and learn.

### Format

3 days, 4 to 5 hour blocks per day, with the same coach each day where possible.

### Daily structure

1. Observe two sessions back to back. Same session type both times, except on the room switch day.
2. 1-hour break. Fill out the observation checklist, debrief with your coach and complete the day's assignment.
3. 1-hour workout. Your choice of class.

### Day by day

- **Day 1, small group: Understanding the environment.** Two back-to-back small group sessions with the same coach. Pay attention to the environment, the culture and the member experience.
- **Day 2, semi-private: Observing the coach.** Two back-to-back semi-private sessions with the same coach. Notice how the coach adjusts attention, communication and session flow.
- **Day 3, room switch: Creating the member experience in different settings.** Coaches move between the small group and semi-private rooms. Notice how their tone, communication and approach adapt to each setting.

### Your tool

The Week 1 observation checklist. Complete it after each session and use it as the agenda for your coach debrief. You'll find it in each floor day, and the floor guide explains what to watch for under each heading.

### Weekly objectives

By the end of the week, you can:

- Describe how coaches greet, carry themselves and run a session
- Explain how tone and approach change between individual attention, small group and semi-private settings
- Identify one coaching behavior worth learning from
- Understand District H's culture, values and expectations
- Begin developing an intentional approach to observing members

### Your role

- Observe only. Don't lead warm-ups, teach movements, give corrections or take on coaching responsibilities.
- Watch the whole session, from the first arrival to the last goodbye, not just the workout.
- If a member asks you for help with a movement, point them to the coach.

### How this connects to the BaseCamp curriculum

Your weekday lessons this week cover why District H exists, the values as behaviors and the professionalism standard. The floor is where you see those lessons in action. When the checklist asks whether a coach's appearance matched the professionalism standard, it means the same standard you're reading about.

### End of week

Answer the end-of-week reflection before your final mentor meeting. Your mentor completes a Week 1 baseline on how you prepare, observe, take notes and take part in mentorship. It's a starting point, not pass or fail.$q$, sort = 6 where week_n = 1 and title = 'On the floor this week';
insert into public.tasks (week_n, sort, kind, title, details, body) select 1, 6, 'lesson', $q$On the floor this week$q$, $q$Three days of shadowing: learn the environment, the culture and the people before you coach in it.$q$, $q$Learn the environment before you learn to coach in it.

Before you can coach people well, you need to understand the environment, the culture and the people you're stepping into. Week 1 is strictly shadowing. Your job is to observe, listen and learn.

### Format

3 days, 4 to 5 hour blocks per day, with the same coach each day where possible.

### Daily structure

1. Observe two sessions back to back. Same session type both times, except on the room switch day.
2. 1-hour break. Fill out the observation checklist, debrief with your coach and complete the day's assignment.
3. 1-hour workout. Your choice of class.

### Day by day

- **Day 1, small group: Understanding the environment.** Two back-to-back small group sessions with the same coach. Pay attention to the environment, the culture and the member experience.
- **Day 2, semi-private: Observing the coach.** Two back-to-back semi-private sessions with the same coach. Notice how the coach adjusts attention, communication and session flow.
- **Day 3, room switch: Creating the member experience in different settings.** Coaches move between the small group and semi-private rooms. Notice how their tone, communication and approach adapt to each setting.

### Your tool

The Week 1 observation checklist. Complete it after each session and use it as the agenda for your coach debrief. You'll find it in each floor day, and the floor guide explains what to watch for under each heading.

### Weekly objectives

By the end of the week, you can:

- Describe how coaches greet, carry themselves and run a session
- Explain how tone and approach change between individual attention, small group and semi-private settings
- Identify one coaching behavior worth learning from
- Understand District H's culture, values and expectations
- Begin developing an intentional approach to observing members

### Your role

- Observe only. Don't lead warm-ups, teach movements, give corrections or take on coaching responsibilities.
- Watch the whole session, from the first arrival to the last goodbye, not just the workout.
- If a member asks you for help with a movement, point them to the coach.

### How this connects to the BaseCamp curriculum

Your weekday lessons this week cover why District H exists, the values as behaviors and the professionalism standard. The floor is where you see those lessons in action. When the checklist asks whether a coach's appearance matched the professionalism standard, it means the same standard you're reading about.

### End of week

Answer the end-of-week reflection before your final mentor meeting. Your mentor completes a Week 1 baseline on how you prepare, observe, take notes and take part in mentorship. It's a starting point, not pass or fail.$q$ where not exists (select 1 from public.tasks where week_n = 1 and title = 'On the floor this week');
insert into public.tasks (week_n, sort, kind, title, details, body) values (1, 7, 'lesson', $q$Floor guide: How to observe a session$q$, $q$Read before Day 1: what to watch before, during and after a session, and how to bring it to your debrief.$q$, $q$### Why you watch first

Before you coach anyone, you learn the room. This week you watch experienced coaches run sessions and notice the things members feel but rarely name: how they were greeted, whether the session started on time, whether anyone got left out. A lot of good coaching happens outside the program and the movements, and you can only learn it by watching on purpose.

### How to observe on purpose

- Watch the whole session, from the first member through the door to the last one out.
- Watch the members as well as the coach. What the coach does matters because of how members respond.
- Write down what you saw, not a verdict. "Greeted every member by name at the door" is useful. "Coach was great" isn't.
- Write your questions down as they come up and bring them to the debrief.
- Observe only. If a member asks you for help, point them to the coach.

### What to watch for

The observation checklist in each floor day groups what to look for into six parts of a session.

**Before the session.** Is the coach there early and set up before members arrive? Do they look the part, and have they read the plan or session notes? The member experience starts before the first rep.

**Greeting and connection.** Does the coach greet people as they arrive and use names? Do they ask questions before giving advice, then actually listen? Small talk and common ground are how trust starts.

**Presence.** Notice voice tone and volume, energy across the whole hour, open and confident posture, and whether the coach scans the whole floor or gets stuck on one person.

**Running the session.** Does it open with a clear purpose, move through smooth transitions, and start and end on time? Is the coach working the room?

**Reading people.** Does the coach speak differently to different members, adjust the plan when needed, and make sure quieter members get attention? Do members seem comfortable and responsive?

**After the session.** Does the coach create a sense of community and check in with members on the way out?

### Comparing settings

Small group and semi-private ask different things of a coach. In small group, watch how one voice holds a whole room. In semi-private, watch how the coach moves between people on different plans. On Day 3, when coaches switch rooms, look for what changes in their tone, communication and presence, and what stays the same.

### Bringing it to your debrief

Your completed checklist is the agenda. Bring specific moments, ask why the coach made the choices they did, and say what you found interesting or challenging. Nobody expects you to have the right answers yet. The skill you're building this week is noticing.$q$);
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 1, 'mc', $q$During your Day 1 observation, a member asks you how to fix their squat. What do you do this week?$q$, $q$["Give them one quick cue, since it's a small fix", "Let them know you're observing and point them to the coach", "Demonstrate the squat so they can copy what you do", "Watch their next set closely and write it down for your debrief"]$q$::jsonb from public.tasks where week_n = 1 and title = $q$Floor guide: How to observe a session$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 1 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 2, 'mc', $q$Which note from today's session will be most useful in your debrief?$q$, $q$["The coach seemed really good with people today", "The workout looked hard and the room was tired", "Great energy, and the music was a good choice", "Coach greeted every member by name at the door"]$q$::jsonb from public.tasks where week_n = 1 and title = $q$Floor guide: How to observe a session$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 3 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 3, 'mc', $q$Why does the observation checklist start with what happens before the session?$q$, $q$["The member experience starts before the first rep", "Setup takes up more of the hour than the workout does", "Coaches are rated mostly on how they prepare", "The plan usually changes once members arrive"]$q$::jsonb from public.tasks where week_n = 1 and title = $q$Floor guide: How to observe a session$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 0 from ins;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 4, 'short', $q$Pick one item from the observation checklist you've never really noticed as a member yourself. Why do you think it matters, and how will you watch for it on Day 1?$q$ from public.tasks where week_n = 1 and title = $q$Floor guide: How to observe a session$q$;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (1, 8, 'lesson', $q$Floor day 1: Understanding the environment$q$, $q$Small group, two back-to-back sessions with the same coach$q$, $q$Today, pay attention to the environment, the culture and the member experience.

### In your debrief

- The gym's values and coaching expectations
- The basic class schedule and structure
- What makes this gym's community unique
- What professionalism looks like here

### Use the observation checklist

Fill it in after each session and bring it to your debrief.

**Before the session**

- Arrived early and was set up before members
- Appearance matched the professionalism standard
- Reviewed the plan or session notes ahead of time

**Greeting and connection**

- Greeted members as they arrived
- Used members' names
- Asked questions before giving advice
- Listened to the answer
- Made small talk or found common ground

**Presence**

- Voice tone and volume fit the moment
- Energy stayed up throughout
- Posture was open and confident
- Scanned the whole floor, not just one person

**Running the session**

- Opened with purpose
- Transitions were smooth
- Started and ended on time
- Actively worked the room

**Reading people**

- Spoke differently to different members
- Adjusted the plan on the fly if needed
- Gave quieter members attention
- Members seemed comfortable and responsive

**After the session**

- Created a community experience
- Checked in with members on the way out

### Today's assignment

Write down five things you noticed about the gym's culture or environment.$q$, 1);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What five things did you notice about the gym's culture or environment today?$q$ from public.tasks where week_n = 1 and floor_day = 1;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What does professionalism look like in this environment, based on what you saw?$q$ from public.tasks where week_n = 1 and floor_day = 1;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (1, 9, 'lesson', $q$Floor day 2: Observing the coach$q$, $q$Semi-private, two back-to-back sessions with the same coach$q$, $q$Today, notice how the coach adjusts attention, communication and session flow.

### In your debrief

- The coach's responsibilities before, during and after class
- Examples of effective communication
- How the coach balances group needs with individual attention

### Use the observation checklist

Fill it in after each session and bring it to your debrief.

**Before the session**

- Arrived early and was set up before members
- Appearance matched the professionalism standard
- Reviewed the plan or session notes ahead of time

**Greeting and connection**

- Greeted members as they arrived
- Used members' names
- Asked questions before giving advice
- Listened to the answer
- Made small talk or found common ground

**Presence**

- Voice tone and volume fit the moment
- Energy stayed up throughout
- Posture was open and confident
- Scanned the whole floor, not just one person

**Running the session**

- Opened with purpose
- Transitions were smooth
- Started and ended on time
- Actively worked the room

**Reading people**

- Spoke differently to different members
- Adjusted the plan on the fly if needed
- Gave quieter members attention
- Members seemed comfortable and responsive

**After the session**

- Created a community experience
- Checked in with members on the way out

### Today's assignment

Write a short reflection on the good coaching you saw that had nothing to do with knowing the program or teaching movements.$q$, 2);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What good coaching did you see today that had nothing to do with knowing the program or teaching movements?$q$ from public.tasks where week_n = 1 and floor_day = 2;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$How did the coach balance the group's needs with individual attention? Give one example.$q$ from public.tasks where week_n = 1 and floor_day = 2;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (1, 10, 'lesson', $q$Floor day 3: Creating the member experience in different settings$q$, $q$Room switch, coaches move between small group and semi-private$q$, $q$Today, watch how the coach's tone, communication and approach adapt as they move between settings.

### In your debrief

- What it means to create a positive training environment
- What you found most interesting or challenging
- One adjustment the coach made to tone, communication or presence

### Use the observation checklist

Fill it in after each session and bring it to your debrief.

**Before the session**

- Arrived early and was set up before members
- Appearance matched the professionalism standard
- Reviewed the plan or session notes ahead of time

**Greeting and connection**

- Greeted members as they arrived
- Used members' names
- Asked questions before giving advice
- Listened to the answer
- Made small talk or found common ground

**Presence**

- Voice tone and volume fit the moment
- Energy stayed up throughout
- Posture was open and confident
- Scanned the whole floor, not just one person

**Running the session**

- Opened with purpose
- Transitions were smooth
- Started and ended on time
- Actively worked the room

**Reading people**

- Spoke differently to different members
- Adjusted the plan on the fly if needed
- Gave quieter members attention
- Members seemed comfortable and responsive

**After the session**

- Created a community experience
- Checked in with members on the way out

### Today's assignment

Identify three things the coach did that contributed to a positive member experience.$q$, 3);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What three things did the coach do that contributed to a positive member experience?$q$ from public.tasks where week_n = 1 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What adjustment to tone, communication or presence did the coach make when moving from one setting to the other?$q$ from public.tasks where week_n = 1 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$What did you find most interesting or challenging today?$q$ from public.tasks where week_n = 1 and floor_day = 3;
insert into public.tasks (week_n, sort, kind, title, details, body) values (1, 11, 'lesson', $q$End-of-week reflection$q$, $q$Answer before your final mentor meeting$q$, $q$Look back over your observation checklists and daily notes from all three days before you answer. Use specific moments where you can.$q$);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What stood out to you most about the gym environment?$q$ from public.tasks where week_n = 1 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What did you notice about the way coaches interacted with members?$q$ from public.tasks where week_n = 1 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$Looking back at your observations this week, which coaching behaviors had the greatest impact on the member experience? Why?$q$ from public.tasks where week_n = 1 and title = 'End-of-week reflection' and sort = 11;
insert into public.floor_weeks (week_n, theme, mentor_guide, self_assessment, eval_title, eval_note) values (1, $q$Shadow and immersion$q$, $q$### Your role this week

The first week sets the tone for the whole internship. You don't need to give the intern every piece of information or expect them to understand everything right away. Help them see what they may not have noticed before. When you show them what a coach does, also help them understand why it matters.

The intern observes only this week: no warm-ups, teaching, cueing or corrections. Their schedule, day-by-day focus and assignments are in the intern's floor plan.

### Setup

- **Schedule:** 3 days, 4 to 5 hour blocks, same coach each day where possible.
- **Each day:** two sessions observed back to back (same type both times, except the room switch day), a 1-hour break for the observation checklist, debrief and assignment, then a 1-hour workout of the intern's choice.
- **Materials:** the intern's floor plan, the Week 1 floor guide, and the observation checklist in each floor day.

### Your responsibilities

- Introduce the intern to the coaching team and members
- Give a tour of the facility and explain how equipment is organized
- Review the class schedule and general expectations
- Explain class preparation and organization, including how to set up and close out tablets for semi-private
- Encourage the intern to observe the entire class, not just the workout
- Debrief with the intern daily
- Evaluate the intern's development at the end of the week

### What you're working toward

By the end of the week the intern can describe how coaches greet, carry themselves and run a session, explain how tone and approach change between small group and semi-private, identify one coaching behavior worth learning from, understand District H's culture, values and expectations, and begin developing an intentional approach to observing members.

### Daily debrief

Use the intern's completed observation checklist as the agenda, then work through the day's topics.

**Day 1, small group: Understanding the environment.**

- Discuss the gym's values and coaching expectations.
- Explain the basic class schedule and structure.
- Discuss what makes this gym's community unique.
- Ask: What experience do we want members to have?
- Talk about what professionalism looks like in this environment.

**Day 2, semi-private: Observing the coach.**

- Discuss the coach's responsibilities before, during and after class.
- Discuss how the coach balances group needs with individual attention.
- Ask: What does an effective class look and feel like?

**Reminder:** help the intern understand that good coaching involves awareness, preparation and decision-making.

**Day 3, room switch: Creating the member experience in different settings.**

- Discuss what it means to create a positive training environment.
- Explain the adaptation in tone, delivery, communication or presence needed when moving from one setting to the other.

**Reminder:** focus on developing the intern's ability to observe and think critically. Whether they have the right answers yet matters much less.

### End-of-week meeting

The intern answers the end-of-week reflection before your final meeting: what stood out about the gym environment, what they noticed about how coaches interact with members, and which coaching behaviors had the greatest impact on the member experience. Read their answers first and ask them to walk you through the examples behind them.

### Week 1 baseline

Rate the intern at the end of the week on the seven competencies in the Week 1 baseline. This is an initial baseline, not a pass or fail assessment. Add strengths observed, areas to develop and a focus for Week 2. If you have questions or concerns about the intern, include them under areas to develop and raise them with leadership.

### Watch for

- Stepping into coaching. Redirect gently: this week is observe only.
- Watching only the workout and missing arrival, transitions and the close
- Notes that give verdicts ("great class") instead of what they actually saw$q$, false, $q$Week 1 baseline$q$, $q$Rate the intern's development at the end of the week. This is an initial baseline, not pass or fail.$q$)
  on conflict (week_n) do update set theme = excluded.theme, mentor_guide = excluded.mentor_guide, self_assessment = excluded.self_assessment, eval_title = excluded.eval_title, eval_note = excluded.eval_note, updated_at = now();
delete from public.floor_checklist_items where week_n = 1;
delete from public.eval_items where week_n = 1;
insert into public.eval_items (week_n, sort, label, detail) values (1, 1, $q$Arrives prepared and on time$q$, $q$Shows up early and ready for each block, with the day's materials in hand.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (1, 2, $q$Shows curiosity and asks questions$q$, $q$Asks thoughtful questions about what they saw and why the coach made the choices they did.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (1, 3, $q$Actively observes the class environment$q$, $q$Watches the whole session, members as well as the coach, from arrival to the close.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (1, 4, $q$Demonstrates professionalism$q$, $q$Appearance, phone use and conduct meet the District H professionalism standard.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (1, 5, $q$Takes thoughtful notes$q$, $q$Completes the observation checklist after each session with specific examples rather than verdicts.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (1, 6, $q$Participates in reflection and mentorship$q$, $q$Engages in the daily debrief and completes the assignments and end-of-week reflection.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (1, 7, $q$Understands basic gym culture and expectations$q$, $q$Can describe District H's values, class structure and what professionalism looks like here.$q$);

-- Week 2: Learning names and building familiarity
update public.tasks set sort = sort + 20 where week_n = 2 and sort between 6 and 19 and floor_day is null and title <> 'On the floor this week' and title not like 'Floor guide:%' and title <> 'End-of-week reflection';
delete from public.tasks where week_n = 2 and (floor_day is not null or title like 'Floor guide:%' or title = 'End-of-week reflection');
update public.tasks set title = $q$On the floor this week$q$, details = $q$Work alongside your coach: check members in, greet them by name and make every member feel seen. No coaching yet.$q$, body = $q$**Theme:** people before programming.

This week you work alongside your coach: checking members in, setting up the semi-private tablets, greeting members by name and supporting the session. Put into practice as much from your Week 1 observation checklist as you can, without any coaching, cueing or corrections.

### Format

Same shifts as Week 1: 3 days, 4 to 5 hour blocks, with the same coach each day where possible.

### Daily structure

1. Work two sessions back to back. Same session type both times, except on the room switch day.
2. 1-hour break. Complete the daily self-check, then debrief with your coach.
3. 1-hour workout. Your choice of class.

### Day by day

- **Day 1, small group: Learning who people are.** Two back-to-back small group sessions with the same coach. Learn at least five member names, greet members by name whenever you can, and notice how members interact with one another.
- **Day 2, semi-private: Becoming comfortable starting conversations.** Two back-to-back semi-private sessions with the same coach. Start brief, casual conversations, ask open-ended questions, listen without rushing to respond or advise, and look for common ground.
- **Day 3, room switch: Making people feel seen and welcomed.** Coaches move between the small group and semi-private rooms. Follow up on something a member shared, connect with members you haven't spoken with yet, and notice how different personalities respond to different approaches.

### Daily tasks

- Check members in through the system and greet each one by name.
- Collect and record scores where needed.
- Semi-private: assign tablets at the start of class and close them out at the end.
- Thank members, say goodbye by name, and ask how they felt.

### Your tools

Read the Week 2 floor guide before Day 1. Each floor day has the daily self-check: complete it in your break and use it as the agenda for your coach debrief.

### By the end of the week you can

- Recognize and remember members' names and check them in smoothly
- Make rounds of the room and connect with every member, including quieter ones
- Start and close out the tablets in semi-private
- Greet members naturally and confidently
- Start brief, genuine conversations
- Ask appropriate questions and actively listen
- Begin recognizing personalities, interests and individual differences
- Understand how small interactions shape the overall member experience

### Your role

- No coaching, cueing or corrections. If a member asks about a movement, bring in the coach.
- Stay out of the way while the coach is instructing.
- Keep your phone away on the floor.
- Listen more than you advise.

### How this connects to the BaseCamp curriculum

This week's lessons cover the client journey and PushPress member basics. The floor guide explains how they connect to what you're doing on the floor.

### End of week

Before your end-of-week mentor meeting, complete the reflection on three members you got to know. Your mentor uses it, along with the after-session checklists, to decide whether you're ready for Week 3.$q$, sort = 6 where week_n = 2 and title = 'On the floor this week';
insert into public.tasks (week_n, sort, kind, title, details, body) select 2, 6, 'lesson', $q$On the floor this week$q$, $q$Work alongside your coach: check members in, greet them by name and make every member feel seen. No coaching yet.$q$, $q$**Theme:** people before programming.

This week you work alongside your coach: checking members in, setting up the semi-private tablets, greeting members by name and supporting the session. Put into practice as much from your Week 1 observation checklist as you can, without any coaching, cueing or corrections.

### Format

Same shifts as Week 1: 3 days, 4 to 5 hour blocks, with the same coach each day where possible.

### Daily structure

1. Work two sessions back to back. Same session type both times, except on the room switch day.
2. 1-hour break. Complete the daily self-check, then debrief with your coach.
3. 1-hour workout. Your choice of class.

### Day by day

- **Day 1, small group: Learning who people are.** Two back-to-back small group sessions with the same coach. Learn at least five member names, greet members by name whenever you can, and notice how members interact with one another.
- **Day 2, semi-private: Becoming comfortable starting conversations.** Two back-to-back semi-private sessions with the same coach. Start brief, casual conversations, ask open-ended questions, listen without rushing to respond or advise, and look for common ground.
- **Day 3, room switch: Making people feel seen and welcomed.** Coaches move between the small group and semi-private rooms. Follow up on something a member shared, connect with members you haven't spoken with yet, and notice how different personalities respond to different approaches.

### Daily tasks

- Check members in through the system and greet each one by name.
- Collect and record scores where needed.
- Semi-private: assign tablets at the start of class and close them out at the end.
- Thank members, say goodbye by name, and ask how they felt.

### Your tools

Read the Week 2 floor guide before Day 1. Each floor day has the daily self-check: complete it in your break and use it as the agenda for your coach debrief.

### By the end of the week you can

- Recognize and remember members' names and check them in smoothly
- Make rounds of the room and connect with every member, including quieter ones
- Start and close out the tablets in semi-private
- Greet members naturally and confidently
- Start brief, genuine conversations
- Ask appropriate questions and actively listen
- Begin recognizing personalities, interests and individual differences
- Understand how small interactions shape the overall member experience

### Your role

- No coaching, cueing or corrections. If a member asks about a movement, bring in the coach.
- Stay out of the way while the coach is instructing.
- Keep your phone away on the floor.
- Listen more than you advise.

### How this connects to the BaseCamp curriculum

This week's lessons cover the client journey and PushPress member basics. The floor guide explains how they connect to what you're doing on the floor.

### End of week

Before your end-of-week mentor meeting, complete the reflection on three members you got to know. Your mentor uses it, along with the after-session checklists, to decide whether you're ready for Week 3.$q$ where not exists (select 1 from public.tasks where week_n = 2 and title = 'On the floor this week');
insert into public.tasks (week_n, sort, kind, title, details, body) values (2, 7, 'lesson', $q$Floor guide: Greeting, connection and presence$q$, $q$Read before Day 1: how to prepare, greet members by name, carry yourself and make rounds of the room.$q$, $q$### Your job this week

You aren't coaching yet. You're checking members in, greeting them by name and making rounds of the room. The goal is simple: make every member feel seen. Connection comes before advice, and members come back to people who make them feel welcome.

### 1. Before the session

- Arrive early and be set up before the first member walks in. In semi-private, that includes the tablets.
- Look the part. Your appearance and posture set the tone before you say a word.
- Open PushPress and review who is booked. Learn the names and faces you can.
- Know where everything is: check-in, the equipment the workout needs, and the workout details.

### 2. Greeting and connection

- Greet every member within the first few seconds of arrival, and use their name.
- Mean it: eye contact, a smile and a real "good to see you."
- Ask one simple question, then listen to the whole answer. "How's your week going?" or "How did you feel after last time?"
- Remember what they tell you and bring it up next time. That is what builds trust.
- Check members in through PushPress without letting it feel like a transaction.

### 3. Presence

- **Voice:** warm, clear and steady. Don't mumble or rush.
- **Posture:** shoulders back, open stance, arms uncrossed.
- **Attention:** scan the room as you work. Don't get stuck in one conversation.
- **Energy:** match the room, then lift it a little.
- **Rounds:** move through the room on purpose and make sure no one gets skipped, especially newer or quieter members.

### What to practice each session

- Learn five member names.
- Greet every person by name within the first 10 minutes.
- Ask each person one question and listen to the full answer.
- Make at least one full lap of the room.

### How this connects to the curriculum

Week 2 introduces the District H client journey (Reclaim, Ascend, Self-Mastery), the idea of seasons rather than permanence, fundamentals first and progressive change, plus PushPress member basics. As you greet people, think about where each one might be in that journey. Keep reading *The Coaching Habit* by Michael Bungay Stanier: questions are how you build connection.$q$);
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 1, 'mc', $q$You're in a good conversation with one member when another walks in the door. What does your floor guide say to do?$q$, $q$["Finish your conversation first, then go and find them", "Let the coach handle the greeting while you keep on talking", "Greet them by name within a few seconds of arriving", "Check them in on the system so you don't interrupt"]$q$::jsonb from public.tasks where week_n = 2 and title = $q$Floor guide: Greeting, connection and presence$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 2 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 2, 'mc', $q$Why ask a member one simple question when you greet them?$q$, $q$["To connect, and learn something to bring up next time", "To find out which part of the workout they want to change", "To check whether they are ready for today's workout", "To keep things moving while they wait to check in"]$q$::jsonb from public.tasks where week_n = 2 and title = $q$Floor guide: Greeting, connection and presence$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 0 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 3, 'mc', $q$Which of these tells you your rounds are working?$q$, $q$["You spent most of the session in conversation with one regular", "Every member got at least one coaching tip from you", "You stayed by the check-in desk to catch every arrival", "Newer and quieter members got a greeting and a question"]$q$::jsonb from public.tasks where week_n = 2 and title = $q$Floor guide: Greeting, connection and presence$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 3 from ins;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 4, 'short', $q$Which part of greeting, connection or presence will be hardest for you this week, and what will you do on Day 1 to practice it?$q$ from public.tasks where week_n = 2 and title = $q$Floor guide: Greeting, connection and presence$q$;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (2, 8, 'lesson', $q$Floor day 1: Names and recognition$q$, $q$Small group, two back-to-back sessions with the same coach$q$, $q$Focus: learning who people are.

- Learn at least five member names.
- Greet members by name whenever you can.
- Notice how members interact with one another.
- Watch how your coach remembers personal details about members.
- Run the daily tasks: check-ins by name, scores, and a goodbye by name.

### Daily self-check

Complete it in your break, before the debrief.

- I felt prepared before the first member arrived
- I greeted every member by name and checked them in
- I learned at least five names today
- I asked at least one question and listened to the answer
- I made a full lap of the room

### Think about

- When did you feel most confident today? When did you feel least confident?$q$, 1);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What difference does it make when someone is recognized by name?$q$ from public.tasks where week_n = 2 and floor_day = 1;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$Who did you greet by name today, and who did you miss?$q$ from public.tasks where week_n = 2 and floor_day = 1;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (2, 9, 'lesson', $q$Floor day 2: Starting conversations$q$, $q$Semi-private, two back-to-back sessions with the same coach$q$, $q$Focus: becoming comfortable starting conversations.

- Start brief, casual conversations.
- Ask open-ended questions about their day, interests or training experience.
- Listen without rushing to respond or offer advice.
- Look for common ground.
- Assign tablets at the start of each session and close them out at the end.

### Conversation starters

- How's your week going?
- How did you feel after last time?

### Daily self-check

Complete it in your break, before the debrief.

- I felt prepared before the first member arrived
- I greeted every member by name and checked them in
- I learned at least five names today
- I asked at least one question and listened to the answer
- I made a full lap of the room

### Think about

- When did you feel most confident today? When did you feel least confident?$q$, 2);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What did you learn about someone that you wouldn't have known if you hadn't started a conversation?$q$ from public.tasks where week_n = 2 and floor_day = 2;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What question got the best response today?$q$ from public.tasks where week_n = 2 and floor_day = 2;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (2, 10, 'lesson', $q$Floor day 3: Building familiarity$q$, $q$Room switch, coaches move between small group and semi-private$q$, $q$Focus: making people feel seen and welcomed.

- Follow up on something a member shared earlier in the week.
- Look for chances to connect with members you haven't spoken with yet.
- Notice how different personalities respond to different approaches.

### Daily self-check

Complete it in your break, before the debrief.

- I felt prepared before the first member arrived
- I greeted every member by name and checked them in
- I learned at least five names today
- I asked at least one question and listened to the answer
- I made a full lap of the room

### Think about

- How does being consistent, day after day, build familiarity and trust?
- When did you feel most confident today? When did you feel least confident?$q$, 3);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$How can small, consistent interactions influence someone's sense of belonging in the gym?$q$ from public.tasks where week_n = 2 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$Which member did you follow up with today, and how did they respond?$q$ from public.tasks where week_n = 2 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$What will you do differently the next time you're on the floor?$q$ from public.tasks where week_n = 2 and floor_day = 3;
insert into public.tasks (week_n, sort, kind, title, details, body) values (2, 11, 'lesson', $q$End-of-week reflection$q$, $q$Complete before your end-of-week mentor meeting$q$, $q$Choose three members you interacted with this week. Answer each question for all three. Leave out anything sensitive or overly personal.$q$);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What did you learn about each person?$q$ from public.tasks where week_n = 2 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What interests, goals or motivations did they share?$q$ from public.tasks where week_n = 2 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$How did you make an effort to connect with each of them?$q$ from public.tasks where week_n = 2 and title = 'End-of-week reflection' and sort = 11;
insert into public.floor_weeks (week_n, theme, mentor_guide, self_assessment, eval_title, eval_note) values (2, $q$Learning names and building familiarity$q$, $q$### Your role this week

The intern works alongside you: checking members in, setting up semi-private tablets, greeting by name and supporting the session. They put into practice what they saw on the Week 1 observation checklist, with no coaching, cueing or corrections. You model connection, give them real tasks, and use the debrief to help them see what it means for members. Their daily plan is in the intern's floor plan.

**Theme:** people before programming.

### Setup

- **Schedule:** 3 days, 4 to 5 hour blocks, two back-to-back sessions of the same type each day (except the room switch day), same coach where possible.
- **Each day:** two sessions, a 1-hour break for the daily self-check and debrief with you, then a 1-hour workout of the intern's choice.
- **Materials:** the intern's floor plan, the Week 2 floor guide, the daily self-check in each floor day, and the Week 2 mentor checklist.

### Day by day: what to look for and ask

- **Day 1, small group: Names and recognition.** The intern aims to learn at least five names, greets by name, and notices how members interact. Point out how you remember personal details. Ask: What difference does it make when someone is recognized by name?
- **Day 2, semi-private: Starting conversations.** The intern starts brief, casual conversations, asks open-ended questions, listens without jumping to advice, and looks for common ground. Ask: What did you learn about someone you wouldn't have known if you hadn't started a conversation?
- **Day 3, room switch: Building familiarity.** The intern follows up on something a member shared, connects with members they haven't spoken to, and notices how personalities respond to different approaches. Ask: How can small, consistent interactions influence someone's sense of belonging in the gym?

### Daily tasks to confirm

- Members checked in through the system and greeted by name
- Scores collected and recorded where needed
- Semi-private: tablets assigned at the start and closed out at the end
- Members thanked, goodbye said by name, and asked how they felt

### After each session

Complete the Week 2 checklist for the intern after every session, so two a day. Give an overall rating (needs work, solid or strong), one thing done well and one thing to fix next session. For names, keep a rough tally of how many members they greeted by name out of how many came in.

### Daily debrief (10 to 15 minutes in the break hour)

1. **Ask first:** What went well? What felt hard?
2. **One thing done well.** Be specific and name the behavior.
3. **One thing to work on next session.** One only, so they can act on it.
4. **Reflection:** go over the day's question and what the intern noticed about the member experience.

### End-of-week mentor meeting

The intern completes the end-of-week reflection before you meet. They choose three members they interacted with and, without recording sensitive information, share what they learned about each person, what interests, goals or motivations the person shared, and how they made an effort to connect. Use it to see whether they are listening and remembering, as well as greeting.

### Watch for

- Staying in the background or sticking to one conversation
- Stepping into coaching or correcting members. Redirect gently.
- Giving advice instead of listening
- Phone use on the floor
- Sloppy records or tablets

### Ready for Week 3

Use the Ready for Week 3 evaluation at the end of the week. The intern moves on when they can do all four.$q$, false, $q$Ready for Week 3?$q$, $q$Rate at the end of Week 2. The intern is ready for Week 3 when they can do all four.$q$)
  on conflict (week_n) do update set theme = excluded.theme, mentor_guide = excluded.mentor_guide, self_assessment = excluded.self_assessment, eval_title = excluded.eval_title, eval_note = excluded.eval_note, updated_at = now();
delete from public.floor_checklist_items where week_n = 2;
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 1, $q$Before the session$q$, $q$Arrived early and was set up$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 2, $q$Before the session$q$, $q$Reviewed who is booked in PushPress$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 3, $q$Before the session$q$, $q$Appearance met the professionalism standard$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 4, $q$Before the session$q$, $q$Phone put away$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 5, $q$Check-in and greeting$q$, $q$Greeted members within the first few seconds$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 6, $q$Check-in and greeting$q$, $q$Used members' names (keep a rough tally of how many)$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 7, $q$Check-in and greeting$q$, $q$Eye contact and a real smile$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 8, $q$Check-in and greeting$q$, $q$Asked one question and listened to the answer$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 9, $q$Check-in and greeting$q$, $q$Checked members in accurately in the system$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 10, $q$During the session$q$, $q$Took scores accurately$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 11, $q$During the session$q$, $q$Asked weights used and recorded them$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 12, $q$During the session$q$, $q$Hi-fives and fist bumps felt natural$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 13, $q$During the session$q$, $q$Made rounds with no one skipped$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 14, $q$During the session$q$, $q$Gave extra attention to newer or quieter members$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 15, $q$During the session$q$, $q$Stayed out of the way during instruction$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 16, $q$Presence$q$, $q$Voice warm, clear and steady$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 17, $q$Presence$q$, $q$Posture open and confident$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 18, $q$Presence$q$, $q$Scanned the room, not stuck in one conversation$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 19, $q$Presence$q$, $q$Energy matched the room$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 20, $q$Post class$q$, $q$Thanked members and said goodbye by name$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (2, 21, $q$Post class$q$, $q$Asked how they felt$q$);
delete from public.eval_items where week_n = 2;
insert into public.eval_items (week_n, sort, label, detail) values (2, 1, $q$Names and check-in$q$, $q$Remembers and uses members' names and checks them in smoothly.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (2, 2, $q$Greeting and conversation$q$, $q$Greets naturally, starts brief conversations, asks appropriate questions and listens.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (2, 3, $q$Rounds and tablets$q$, $q$Makes rounds that include quieter members and runs the tablets in semi-private.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (2, 4, $q$Understands the member experience$q$, $q$Can explain how small interactions shape the member experience.$q$);

-- Week 3: Member goals and motivations
update public.tasks set sort = sort + 20 where week_n = 3 and sort between 6 and 19 and floor_day is null and title <> 'On the floor this week' and title not like 'Floor guide:%' and title <> 'End-of-week reflection';
delete from public.tasks where week_n = 3 and (floor_day is not null or title like 'Floor guide:%' or title = 'End-of-week reflection');
update public.tasks set title = $q$On the floor this week$q$, details = $q$Understand the person behind the goal through natural, respectful conversations and active listening.$q$, body = $q$Understanding the person behind the goal.

A goal only tells part of the story. This week, practice understanding why a goal matters to the member.

### Daily structure

Keep the four-hour structure each day:

- **Hours 1 to 2:** observation and appropriate member conversations
- **Hours 3 to 4:** study, reflection and mentor discussion

### Day by day

- **Day 1: What brings people here?** Understand why members start or continue training.
- **Day 2: Goals in the member's words.** Learn what members are working toward and how they define progress.
- **Day 3: Motivation, meaning and support.** Understand what helps members stay engaged.

### Objectives

- Learn about members' goals in their own words.
- Explore what makes training meaningful or important to them.
- Practice open-ended, respectful questions.
- Listen for immediate goals and bigger-picture motivations.
- Recognize that people have different reasons for training and that goals can change.

### Your role and boundaries

- You still don't coach, cue or correct movement.
- Invite conversation naturally. Don't interrogate or pressure members.
- Respect that some members may not want to discuss personal goals.
- Don't offer programming changes, nutrition advice, medical guidance or unsolicited solutions.
- Don't promise outcomes or make assumptions about what a member should want.
- Share relevant observations with your mentor privately and respectfully.

### From the BaseCamp curriculum

This week's lessons focus on class operations and writing useful session notes, and the system you'll use is PushPress session notes. Filmed reps start this week and are reviewed with your mentor every week through Week 6.

- In hours 3 to 4, write short PushPress session notes on the members you spoke with: what they shared in their own words and what to follow up on. Keep them factual and leave out sensitive or overly personal details.
- One filmed rep this week: a short greeting and conversation clip, reviewed with your mentor during hours 3 to 4.
- Daily online lesson and homework (homework unlocks next week).
- Team huddle, and tracking your own six health pillars in the HSN app.
- Reading: *The Coaching Habit* by Michael Bungay Stanier. Asking a question and then "And what else?" fits this week's theme.

### End-of-week outcome

You can explain why understanding goals and motivations matters, identify different reasons people train, and show curiosity through respectful questions and active listening.$q$, sort = 6 where week_n = 3 and title = 'On the floor this week';
insert into public.tasks (week_n, sort, kind, title, details, body) select 3, 6, 'lesson', $q$On the floor this week$q$, $q$Understand the person behind the goal through natural, respectful conversations and active listening.$q$, $q$Understanding the person behind the goal.

A goal only tells part of the story. This week, practice understanding why a goal matters to the member.

### Daily structure

Keep the four-hour structure each day:

- **Hours 1 to 2:** observation and appropriate member conversations
- **Hours 3 to 4:** study, reflection and mentor discussion

### Day by day

- **Day 1: What brings people here?** Understand why members start or continue training.
- **Day 2: Goals in the member's words.** Learn what members are working toward and how they define progress.
- **Day 3: Motivation, meaning and support.** Understand what helps members stay engaged.

### Objectives

- Learn about members' goals in their own words.
- Explore what makes training meaningful or important to them.
- Practice open-ended, respectful questions.
- Listen for immediate goals and bigger-picture motivations.
- Recognize that people have different reasons for training and that goals can change.

### Your role and boundaries

- You still don't coach, cue or correct movement.
- Invite conversation naturally. Don't interrogate or pressure members.
- Respect that some members may not want to discuss personal goals.
- Don't offer programming changes, nutrition advice, medical guidance or unsolicited solutions.
- Don't promise outcomes or make assumptions about what a member should want.
- Share relevant observations with your mentor privately and respectfully.

### From the BaseCamp curriculum

This week's lessons focus on class operations and writing useful session notes, and the system you'll use is PushPress session notes. Filmed reps start this week and are reviewed with your mentor every week through Week 6.

- In hours 3 to 4, write short PushPress session notes on the members you spoke with: what they shared in their own words and what to follow up on. Keep them factual and leave out sensitive or overly personal details.
- One filmed rep this week: a short greeting and conversation clip, reviewed with your mentor during hours 3 to 4.
- Daily online lesson and homework (homework unlocks next week).
- Team huddle, and tracking your own six health pillars in the HSN app.
- Reading: *The Coaching Habit* by Michael Bungay Stanier. Asking a question and then "And what else?" fits this week's theme.

### End-of-week outcome

You can explain why understanding goals and motivations matters, identify different reasons people train, and show curiosity through respectful questions and active listening.$q$ where not exists (select 1 from public.tasks where week_n = 3 and title = 'On the floor this week');
insert into public.tasks (week_n, sort, kind, title, details, body) values (3, 7, 'lesson', $q$Floor guide: Listening for the why behind a goal$q$, $q$Read before Day 1: why goals are personal, the Ask > Listen > Clarify > Reflect framework, and what to avoid.$q$, $q$### Why this matters

Members don't all come to the gym for the same reason. One person may want to get stronger; another may want more energy, confidence, better health, community, or the ability to do more outside the gym. Taking time to understand the person can make training feel more relevant and supportive.

### Key concepts

**Goals are personal.** A goal is meaningful because of what it represents to the individual. Don't decide what should matter. Ask, listen and use the member's own words.

**Motivation can have more than one layer.** A member may name a visible goal, such as improving a lift or building consistency. There may be another reason it matters, such as confidence, independence, health, enjoyment or taking part more fully in life. Don't assume; let the member tell you.

**Progress means different things to different people.** It may be measured in performance, confidence, consistency, energy, movement quality or everyday life. The member gets to define progress.

**Listening is active.** Give your attention, allow pauses, ask one relevant follow-up, reflect back what you heard, and avoid turning every answer into a recommendation.

**Curiosity without pressure.** A good conversation is an invitation and should never feel like an interrogation. Some members will enjoy talking about goals; others prefer privacy. Respect both.

### The conversation framework: Ask > Listen > Clarify > Reflect

1. **Ask.** Use a simple open question: "What brought you to training?"
2. **Listen.** Let the member answer in their own words. Avoid interrupting.
3. **Clarify.** Ask one follow-up: "What would that make possible for you?" or "What does progress look like to you?"
4. **Reflect.** Summarize briefly: "It sounds like being able to keep up with your kids is a big part of why this matters."

### Question bank

- **Starting point:** What got you started with training?
- **Current focus:** Is there something you're working toward right now?
- **Meaning:** What would reaching that goal mean to you?
- **Progress:** How do you know when training is going well for you?
- **Consistency:** What helps you keep showing up when life gets busy?
- **Support:** What kind of support from a coach is most helpful to you?

### What to avoid

- Assuming why someone trains based on age, appearance, ability or attendance
- Comparing one member's goals with another's
- Suggesting one type of goal is more valid than another
- Giving advice when the member hasn't asked for it
- Pushing for personal details or treating a casual conversation like an intake interview

### Takeaway

Your job this week is to understand what matters to each member, and the way to do that is to give them room to tell you. Finding the right answer for them can wait.$q$);
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 1, 'mc', $q$A member tells you they want to get stronger. Using Ask > Listen > Clarify > Reflect, what's a good next step?$q$, $q$["Suggest they add one extra strength day each week", "Tell them that most members want the same thing", "Ask whether they have been eating enough protein", "Ask what getting stronger would make possible"]$q$::jsonb from public.tasks where week_n = 3 and title = $q$Floor guide: Listening for the why behind a goal$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 3 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 2, 'mc', $q$Which of these is an open-ended question?$q$, $q$["What do you enjoy most about coming in?", "Are you working toward a goal right now?", "Do you like the small group classes here?", "Is today a heavy day on your program?"]$q$::jsonb from public.tasks where week_n = 3 and title = $q$Floor guide: Listening for the why behind a goal$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 0 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 3, 'mc', $q$When you ask about goals, a member gives a short answer and changes the subject. What should you do?$q$, $q$["Ask a more specific question so they open up", "Tell your mentor the member seems unmotivated", "Respect it and keep the conversation light", "Explain why having a goal will help their training"]$q$::jsonb from public.tasks where week_n = 3 and title = $q$Floor guide: Listening for the why behind a goal$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 2 from ins;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 4, 'short', $q$Write one open-ended question you plan to use this week and the follow-up you would ask after it. How will you respond if a member would rather not talk about their goals?$q$ from public.tasks where week_n = 3 and title = $q$Floor guide: Listening for the why behind a goal$q$;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (3, 8, 'lesson', $q$Floor day 1: What brings people here?$q$, $q$Hours 1 to 2 on the floor, hours 3 to 4 study and mentor discussion$q$, $q$Focus: understand why members start or continue training.

### Hours 1 to 2

- Keep greeting members by name.
- When the conversation naturally allows, ask what brought them to the gym or what they enjoy about training.
- Listen without assuming everyone trains for the same reason.
- Notice how coaches show awareness of member goals.

### Conversation starters

- What got you started with training?
- What do you enjoy most about coming in?

### Hours 3 to 4

Write short PushPress session notes on the members you spoke with: what they shared in their own words and what to follow up on. Keep them factual and leave out sensitive or overly personal details. Then study, reflect and meet with your mentor.$q$, 1);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What surprised you about why people train?$q$ from public.tasks where week_n = 3 and floor_day = 1;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$How did you see a coach show awareness of a member's goals today?$q$ from public.tasks where week_n = 3 and floor_day = 1;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (3, 9, 'lesson', $q$Floor day 2: Goals in the member's words$q$, $q$Hours 1 to 2 on the floor, hours 3 to 4 study and mentor discussion$q$, $q$Focus: learn what members are working toward.

### Hours 1 to 2

- When it's appropriate, ask what a member hopes to get out of training.
- Use one thoughtful follow-up to understand what the goal means to them.
- Notice that goals may be about performance, health, lifestyle, confidence or community.
- Listen for how the member defines progress.

### Conversation starters

- Is there something you're working toward right now?
- What would progress look or feel like for you?

### Hours 3 to 4

Write short PushPress session notes on the members you spoke with: what they shared in their own words and what to follow up on. Keep them factual and leave out sensitive or overly personal details. Then study, reflect and meet with your mentor.

### Think about

- Which kind of goal did you hear most today, and which did you not hear at all?$q$, 2);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$How did a member define progress, and how was it different from what you expected?$q$ from public.tasks where week_n = 3 and floor_day = 2;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What follow-up question helped you understand what a goal meant to someone?$q$ from public.tasks where week_n = 3 and floor_day = 2;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (3, 10, 'lesson', $q$Floor day 3: Motivation, meaning and support$q$, $q$Hours 1 to 2 on the floor, hours 3 to 4 study and mentor discussion$q$, $q$Focus: understand what helps members stay engaged.

### Hours 1 to 2

- Ask what they enjoy or find rewarding about training.
- When it's appropriate, ask what helps them stay consistent when life gets busy.
- Notice what kinds of encouragement or support different members value.

### Conversation starters

- What keeps you coming back?
- What kind of support from a coach is most helpful to you?

### Hours 3 to 4

Write short PushPress session notes on the members you spoke with: what they shared in their own words and what to follow up on. Keep them factual and leave out sensitive or overly personal details. Then study, reflect and meet with your mentor.$q$, 3);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What kinds of encouragement or support did different members say they value?$q$ from public.tasks where week_n = 3 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$How can a coach acknowledge a goal without making assumptions?$q$ from public.tasks where week_n = 3 and floor_day = 3;
insert into public.floor_weeks (week_n, theme, mentor_guide, self_assessment, eval_title, eval_note) values (3, $q$Member goals and motivations$q$, $q$### Your role this week

The intern practices understanding why a goal matters to a member through natural, respectful conversations and active listening. They still don't coach, cue or correct movement, and they don't offer programming changes, nutrition advice, medical guidance or unsolicited solutions. You model the approach, protect members' privacy, and use the mentor discussion to turn conversations into learning. Their daily plan is in the intern's floor plan.

### Setup

- **Structure:** hours 1 to 2 observation and appropriate member conversations; hours 3 to 4 study, reflection and mentor discussion.
- **Materials:** the intern's floor plan, the Week 3 floor guide, and the Week 3 mentor checklist, completed after each day.
- **Weekly rhythm to confirm:** online lesson and homework done, huddle attended, own six pillars tracked in HSN, filmed rep reviewed with you, and *The Coaching Habit* reading on track.

### Model the framework

Show the intern Ask > Listen > Clarify > Reflect in your own conversations: one open question, let the answer land, one follow-up, then a short reflection. Let them see you back off when a member prefers privacy.

### Day by day: what to look for and ask

- **Day 1: What brings people here?** The intern keeps greeting by name and, when it fits, asks what brought a member to the gym or what they enjoy. Look for no assumptions and awareness of how coaches speak to goals. Ask: What surprised you about why people train?
- **Day 2: Goals in the member's words.** The intern asks what a member hopes to get out of training, uses one thoughtful follow-up, and listens for how the member defines progress. Ask: How did the member define progress, and how was it different from what you expected?
- **Day 3: Motivation, meaning and support.** The intern asks what is rewarding or what helps members stay consistent, and notices what encouragement different members value. Ask: How can a coach acknowledge a goal without making assumptions?

### Mentor discussion (hours 3 to 4)

1. **Ask first:** What conversations did you have, and what did you hear in the member's own words?
2. **Walk one through:** Ask, Listen, Clarify, Reflect. Where did it go well? Where did you want to give advice?
3. **One thing done well, one thing to work on next day.**
4. **Check boundaries:** any pressure, assumptions or solutions offered?
5. **Review:** their floor guide answers and their PushPress notes (factual, no sensitive details). Also talk through: why the reason for training matters as much as the stated goal, what they can do to show they're listening, why they should hold back from offering a solution, and how to respect a member who doesn't want to discuss goals.

### After each day

Complete the Week 3 checklist. Note how many conversations you observed and how many different reasons for training the intern heard. Give an overall rating (needs work, solid or strong), one thing done well and one thing to work on next day.

### Filmed rep

Review the short greeting and conversation clip together. Look for pauses, one follow-up, a brief reflection back, and no rush to advise. Filmed reps are reviewed weekly through Week 6.

### Watch for

- Interrogating: stacked questions or pushing for personal details
- Giving advice, solutions or promises when not asked
- Assuming reasons from age, appearance, ability or attendance, or comparing members
- Sharing what a member said beyond you. Observations stay private and respectful.

### Ready for Week 4

Use the Ready for Week 4 evaluation at the end of the week. Note habits matter now: the Presenter gate in Week 12 includes a systems check that member records and session notes are complete and accurate, so good note habits start this week.$q$, false, $q$Ready for Week 4?$q$, $q$Rate at the end of Week 3. The intern is ready for Week 4 when they can do all three.$q$)
  on conflict (week_n) do update set theme = excluded.theme, mentor_guide = excluded.mentor_guide, self_assessment = excluded.self_assessment, eval_title = excluded.eval_title, eval_note = excluded.eval_note, updated_at = now();
delete from public.floor_checklist_items where week_n = 3;
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 1, $q$Greeting and invitation$q$, $q$Greeted members by name$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 2, $q$Greeting and invitation$q$, $q$Invited conversation naturally$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 3, $q$Greeting and invitation$q$, $q$Backed off when a member wasn't interested$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 4, $q$Asking$q$, $q$Used open-ended questions$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 5, $q$Asking$q$, $q$Asked one relevant follow-up$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 6, $q$Asking$q$, $q$Did not stack questions$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 7, $q$Listening$q$, $q$Gave full attention, phone away$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 8, $q$Listening$q$, $q$Allowed pauses$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 9, $q$Listening$q$, $q$Did not interrupt$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 10, $q$Reflecting$q$, $q$Reflected back briefly what they heard$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 11, $q$Reflecting$q$, $q$Used the member's own words$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 12, $q$Boundaries$q$, $q$No programming, nutrition or medical advice$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 13, $q$Boundaries$q$, $q$No unsolicited solutions or promises$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 14, $q$Boundaries$q$, $q$No assumptions about why someone trains$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 15, $q$Boundaries$q$, $q$No pressure or interview-style questions$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 16, $q$Follow-through$q$, $q$Shared observations with mentor privately$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (3, 17, $q$Follow-through$q$, $q$PushPress notes factual, no sensitive details$q$);
delete from public.eval_items where week_n = 3;
insert into public.eval_items (week_n, sort, label, detail) values (3, 1, $q$Why goals matter$q$, $q$Can explain why understanding a member's goals and motivations matters.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (3, 2, $q$Reasons people train$q$, $q$Can name different reasons people train, heard in members' own words.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (3, 3, $q$Respectful questions and listening$q$, $q$Asks open-ended, respectful questions and listens without jumping to solutions.$q$);

-- Week 4: Different personalities and communication
update public.tasks set sort = sort + 20 where week_n = 4 and sort between 6 and 19 and floor_day is null and title <> 'On the floor this week' and title not like 'Floor guide:%' and title <> 'End-of-week reflection';
delete from public.tasks where week_n = 4 and (floor_day is not null or title like 'Floor guide:%' or title = 'End-of-week reflection');
update public.tasks set title = $q$On the floor this week$q$, details = $q$Recognizing different personalities and adapting how you connect, without labeling anyone.$q$, body = $q$Connection is not one-size-fits-all. In Weeks 2 and 3 you learned names, started conversations, and listened for what matters to people. This week you notice that members communicate and connect in different ways, and you practice being observant, respectful, and flexible without making assumptions or putting anyone into a fixed personality category.

### Format and daily structure

Keep the four-hour day:

- **Hours 1 to 2:** observation and appropriate member interactions.
- **Hours 3 to 4:** study, reflection, and mentor discussion.

### Day by day

- **Day 1, Notice before you approach.** Observe the different ways members interact.
- **Day 2, Adjust your approach.** Practice matching your approach to the moment and the person.
- **Day 3, Flexibility and inclusion.** Reflect on how different approaches help people feel comfortable.

Read the floor guide before Day 1. Each floor day has its own page with what to do and the questions to answer in hours 3 to 4.

### Weekly objectives

- Notice how different members prefer to interact and communicate.
- Recognize verbal and nonverbal signs that someone is open to conversation or prefers space.
- Practice adjusting your approach while staying genuine and respectful.
- Avoid assuming that one communication style works for everyone.
- Understand that adapting your approach is part of making people feel comfortable and included.

### Your role and boundaries

- Be curious and observant, not judgmental.
- Do not diagnose, label, or stereotype a member's personality.
- Respect signals that someone is busy, tired, focused, or not interested in talking.
- Do not force conversation or take a short response personally.
- Continue to avoid coaching, movement corrections, and unsolicited advice. You do not cue, correct, or lead any part of class in Weeks 1 to 6.

### How this connects to the BaseCamp curriculum

The Week 4 curriculum focus is presence: your tone, posture, and attention on the floor. Your own tone, pace, and body language are part of this week's observation.

- **Filmed rep:** in hours 3 to 4, review one short clip with your mentor and look at your own tone, posture, and attention. Filmed reps are reviewed weekly in Weeks 3 to 6.
- **PushPress:** keep session notes factual. Write the specific behaviors you observed, not labels.
- **Every week:** the daily online lesson and homework (homework unlocks next week), the team huddle, and tracking your own six health pillars in the HSN app.
- **Reading:** The Coaching Habit by Michael Bungay Stanier.

### End-of-week outcome

By the end of Week 4 you can describe specific ways members differ in their communication preferences, recognize cues about when and how to engage, and explain why a coach adapts their approach while treating each member as an individual.$q$, sort = 6 where week_n = 4 and title = 'On the floor this week';
insert into public.tasks (week_n, sort, kind, title, details, body) select 4, 6, 'lesson', $q$On the floor this week$q$, $q$Recognizing different personalities and adapting how you connect, without labeling anyone.$q$, $q$Connection is not one-size-fits-all. In Weeks 2 and 3 you learned names, started conversations, and listened for what matters to people. This week you notice that members communicate and connect in different ways, and you practice being observant, respectful, and flexible without making assumptions or putting anyone into a fixed personality category.

### Format and daily structure

Keep the four-hour day:

- **Hours 1 to 2:** observation and appropriate member interactions.
- **Hours 3 to 4:** study, reflection, and mentor discussion.

### Day by day

- **Day 1, Notice before you approach.** Observe the different ways members interact.
- **Day 2, Adjust your approach.** Practice matching your approach to the moment and the person.
- **Day 3, Flexibility and inclusion.** Reflect on how different approaches help people feel comfortable.

Read the floor guide before Day 1. Each floor day has its own page with what to do and the questions to answer in hours 3 to 4.

### Weekly objectives

- Notice how different members prefer to interact and communicate.
- Recognize verbal and nonverbal signs that someone is open to conversation or prefers space.
- Practice adjusting your approach while staying genuine and respectful.
- Avoid assuming that one communication style works for everyone.
- Understand that adapting your approach is part of making people feel comfortable and included.

### Your role and boundaries

- Be curious and observant, not judgmental.
- Do not diagnose, label, or stereotype a member's personality.
- Respect signals that someone is busy, tired, focused, or not interested in talking.
- Do not force conversation or take a short response personally.
- Continue to avoid coaching, movement corrections, and unsolicited advice. You do not cue, correct, or lead any part of class in Weeks 1 to 6.

### How this connects to the BaseCamp curriculum

The Week 4 curriculum focus is presence: your tone, posture, and attention on the floor. Your own tone, pace, and body language are part of this week's observation.

- **Filmed rep:** in hours 3 to 4, review one short clip with your mentor and look at your own tone, posture, and attention. Filmed reps are reviewed weekly in Weeks 3 to 6.
- **PushPress:** keep session notes factual. Write the specific behaviors you observed, not labels.
- **Every week:** the daily online lesson and homework (homework unlocks next week), the team huddle, and tracking your own six health pillars in the HSN app.
- **Reading:** The Coaching Habit by Michael Bungay Stanier.

### End-of-week outcome

By the end of Week 4 you can describe specific ways members differ in their communication preferences, recognize cues about when and how to engage, and explain why a coach adapts their approach while treating each member as an individual.$q$ where not exists (select 1 from public.tasks where week_n = 4 and title = 'On the floor this week');
insert into public.tasks (week_n, sort, kind, title, details, body) values (4, 7, 'lesson', $q$Floor guide: Noticing different ways people connect$q$, $q$Read before Day 1. Reading cues, describing behavior, and adapting while staying genuine.$q$, $q$Members communicate and engage in different ways. One person loves a long conversation before class; another wants a quick hello and quiet time to get ready. The same person may want different things on different days. When you notice and adjust, people feel comfortable and included.

### Key concepts

1. **Connection is not one-size-fits-all.** Warmth stays the same. How much you say, when you say it, and your tone can change.
2. **Describe behavior, don't label people.** Write what you saw or heard, such as "gave short answers and kept stretching," instead of a label like "shy" or "difficult." One observation does not define someone.
3. **Read the cues.** Eye contact, body orientation, response length, and whether someone keeps the conversation going all give clues about timing. Cues are clues, not conclusions.
4. **Adapt and stay genuine.** Adjusting your timing, tone, and length of conversation does not make you fake. It shows respect.
5. **People change day to day.** Stress, timing, and the training day can change how much someone wants to talk. Don't assume yesterday's response applies today.
6. **Inclusion looks different for different people.** For one person it is a long check-in. For another it is a warm hello and space to focus.

### Framework: Notice, Approach, Read, Adjust

- **Notice:** before you approach, watch tone, pace, body language, and timing.
- **Approach:** start with a warm, simple greeting.
- **Read:** watch and listen for verbal and nonverbal feedback.
- **Adjust:** keep it brief, or let it grow naturally. Respect "not now."

### Reading the cues

**May be open to conversation:**

- Faces you and makes eye contact
- Gives longer answers
- Asks you a question
- Lingers or smiles

**May prefer space or focus:**

- Focused on setup or warm-up
- Short answers or turns away
- Headphones in, checking the clock
- Looks busy, tired, or concentrating

Use these signs with care. Any one cue could have another explanation.

### Describe it, don't label it

- Instead of "shy": gave short answers and looked at the floor.
- Instead of "difficult": said "not now" and kept stretching.
- Instead of "outgoing": started the conversation and asked me a question.

### What to avoid

- Putting people into personality categories or predicting their behavior.
- Assuming a quiet member is unfriendly or an outgoing member always wants to talk.
- Forcing conversation or taking a short response personally.
- Coaching, correcting movement, or offering unsolicited advice.

### Takeaway

Your job this week is to notice, respect, and adjust so each person feels comfortable. Deciding what "type" of person someone is was never part of the job.$q$);
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 1, 'mc', $q$Which PushPress note follows the "describe it, don't label it" idea?$q$, $q$["Shy member, did not want to talk today", "Gave short answers and kept stretching", "Difficult before class, best to avoid", "Outgoing, always happy to chat"]$q$::jsonb from public.tasks where week_n = 4 and title = $q$Floor guide: Noticing different ways people connect$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 1 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 2, 'mc', $q$A member gives you a one-word answer, keeps their headphones in, and keeps setting up. What do you do?$q$, $q$["Ask a few more questions so they open up", "Ask your mentor to check if something is wrong", "Keep it to a warm hello and give them space", "Tell them they seem quiet today and ask why"]$q$::jsonb from public.tasks where week_n = 4 and title = $q$Floor guide: Noticing different ways people connect$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 2 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 3, 'mc', $q$Yesterday a member chatted with you for ten minutes. Today they keep it short. What is the best way to read this?$q$, $q$["People change day to day, so respond to today", "They are upset with you and you should apologize", "Their real personality is quiet and reserved", "You should push for yesterday's conversation"]$q$::jsonb from public.tasks where week_n = 4 and title = $q$Floor guide: Noticing different ways people connect$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 0 from ins;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 4, 'short', $q$Pick one interaction from this week where you adjusted your approach. What did you notice first, what did you change, and how did you stay genuine?$q$ from public.tasks where week_n = 4 and title = $q$Floor guide: Noticing different ways people connect$q$;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (4, 8, 'lesson', $q$Floor day 1: Notice before you approach$q$, $q$Observe the different ways members engage and communicate$q$, $q$Today you watch before you approach.

- Continue greeting members by name.
- Notice who enjoys conversation, who prefers a quick greeting, and who is focused on getting ready.
- Pay attention to tone, pace, body language, and timing.
- Do not label people. Record only the specific behaviors you observe.

### Think about

- What cues suggested a member was open to conversation or preferred space?
- How did you choose to approach each interaction?
- Which of your notes describe a behavior, and which slipped into a label?

Keep your notes free of private or identifying details.$q$, 1);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What did you observe? Describe specific words or behaviors without labeling the person.$q$ from public.tasks where week_n = 4 and floor_day = 1;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$How did a member respond when you approached? What do you know, and what are you assuming?$q$ from public.tasks where week_n = 4 and floor_day = 1;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$What would you repeat or change next time?$q$ from public.tasks where week_n = 4 and floor_day = 1;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (4, 9, 'lesson', $q$Floor day 2: Adjust your approach$q$, $q$Practice adjusting timing, tone, and conversation length$q$, $q$Today you practice matching your approach to the moment and the person.

- Use a warm, simple greeting with each member.
- Allow some conversations to be brief and others to develop naturally.
- Notice whether your timing, tone, or amount of conversation changes.
- Listen for verbal and nonverbal feedback and respond respectfully.

### Think about

- What did you change about your approach today?
- How did the member respond?
- What cues told you to keep it short, and what cues told you to let it grow?$q$, 2);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$How did you choose to approach an interaction today, and what did you adjust: timing, tone, or length?$q$ from public.tasks where week_n = 4 and floor_day = 2;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$How did the member respond? What do you know, and what are you assuming?$q$ from public.tasks where week_n = 4 and floor_day = 2;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$What would you repeat or change next time?$q$ from public.tasks where week_n = 4 and floor_day = 2;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (4, 10, 'lesson', $q$Floor day 3: Flexibility and inclusion$q$, $q$Reflect on how adaptable interactions help people feel welcome$q$, $q$Today you reflect on how flexible, adaptable interactions help people feel welcome.

- Connect with members you have not spoken with much, when appropriate.
- Practice being welcoming without expecting everyone to respond the same way.
- Notice whether a member's communication preference changes depending on the day or situation.
- Identify one way to make interactions feel more personal without being intrusive.

### Think about

- Why is it important not to assume a person always wants the same kind of interaction?
- Choose one interaction where you adjusted your approach. What was happening in the moment, and what did you do differently: timing, tone, length, or question?
- What did you learn about adapting without making assumptions?

Leave out sensitive personal details when you write about a member.$q$, 3);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What cues suggested a member was open to conversation or preferred space today?$q$ from public.tasks where week_n = 4 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$Describe one interaction where you adjusted your approach. How did you stay genuine and respectful?$q$ from public.tasks where week_n = 4 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$What does making someone feel included look like for different people?$q$ from public.tasks where week_n = 4 and floor_day = 3;
insert into public.tasks (week_n, sort, kind, title, details, body) values (4, 11, 'lesson', $q$End-of-week reflection$q$, $q$Answer before your end-of-week mentor meeting$q$, $q$Look back over all three days. Describe behaviors, not labels, and leave out private or identifying details about members.

Also think about how your approach changed depending on the person or moment, how adaptability helps members feel respected and included, one thing you understand better about connecting with different people, and one question you want to discuss with your mentor.$q$);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What differences did you notice in how members prefer to interact?$q$ from public.tasks where week_n = 4 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What is one example of an observation you made without turning it into a label?$q$ from public.tasks where week_n = 4 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$What did you learn about the limits of reading body language or tone?$q$ from public.tasks where week_n = 4 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 4, 'short', $q$What is one thing you want to practice in Week 5?$q$ from public.tasks where week_n = 4 and title = 'End-of-week reflection' and sort = 11;
insert into public.floor_weeks (week_n, theme, mentor_guide, self_assessment, eval_title, eval_note) values (4, $q$Different personalities and communication$q$, $q$*Draft for Melissa's review.*

### Your role this week

The intern practices noticing that members communicate and connect in different ways, and adjusting their timing, tone, and length of conversation while staying genuine. They describe behaviors, never label people, and they still do not coach, cue, correct, or offer advice. You model reading the room, protect members' privacy, and use the mentor discussion to separate what the intern saw from what they assumed.

### Setup

- **Structure:** hours 1 to 2 observation and appropriate member interactions. Hours 3 to 4 study, reflection, and mentor discussion.
- **Materials:** the intern's floor plan, the Week 4 floor guide, and the Week 4 mentor checklist (complete it after each floor day).
- **Weekly rhythm to confirm:** online lesson and homework done, huddle attended, own six pillars tracked in HSN, filmed rep reviewed with you, and The Coaching Habit reading on track.

### Before the week begins

- Plan when you will film a short clip of the intern on the floor for the presence review.
- Think of two or three members who engage very differently, so you can point the intern toward the contrast without naming a "type."

### Model the framework

Show the intern Notice, Approach, Read, Adjust in your own interactions. Let them see you pause before approaching, open with a warm, simple greeting, read the response, and then either keep it brief or let it grow. Point out a moment when you respected "not now," and say what cue you were reading. Talk about the behavior you saw, never a label.

### Day by day: what to look for and ask

- **Day 1, Notice before you approach.** The intern keeps greeting by name and watches tone, pace, body language, and timing. Look for notes that describe behavior rather than labels. Ask: What did you see that told you someone wanted to talk, or wanted space?
- **Day 2, Adjust your approach.** The intern greets each member warmly and lets some conversations stay brief while others grow. Look for visible changes in timing and length, and respect for short answers. Ask: What did you change about your approach today, and how did the member respond?
- **Day 3, Flexibility and inclusion.** The intern connects with members they have spoken to less, without forcing it, and notices preferences that change by day or situation. Ask: What does making someone feel included look like for different people?

### Mentor discussion (hours 3 to 4)

1. **Ask first:** What differences in engagement did you notice today? Note the ones they describe.
2. **Walk one interaction through:** Notice, Approach, Read, Adjust. What did they know, and what were they assuming?
3. **Check the language:** read their reflections and PushPress notes together. Turn any label into a behavior.
4. **One thing done well, one thing to work on next day.** Be specific and name the behavior.
5. **Check boundaries:** any labels, forced conversation, coaching, or unsolicited advice?

### Filmed clip review

Review the short clip together, focused on the intern's own presence: tone, posture, and attention. Look for a warm, steady voice, an open stance, scanning the room with the phone away, and whether their energy changed with different members. Weekly filmed reps continue through Week 6.

### Watch for

- Labeling members ("shy," "difficult," "outgoing") in conversation, reflections, or notes
- Taking a short answer personally, or pushing to keep a conversation going
- Assuming today matches yesterday
- Talking only with the members who are easy to talk to
- Drifting into coaching, corrections, or advice. Redirect gently.

### Boundaries

The intern observes, greets, and has appropriate conversations. No labels, stereotypes, or predictions about personality. No forcing conversation. No coaching, movement corrections, or unsolicited advice, and no leading any part of class.

### Ready for Week 5 if the intern can

- Describe specific ways members differ in how they prefer to communicate
- Recognize cues about when and how to engage
- Adjust their approach while staying warm and genuine
- Explain why a coach adapts while treating each member as an individual

### Mentor reflection

- Did the intern describe behavior or reach for labels?
- Did they adapt in the moment, or use one approach for everyone?
- What should they keep practicing in Week 5, when they start presenting the workout briefing?$q$, false, $q$Ready for Week 5?$q$, $q$Drafted from Melissa's Week 4 end-of-week outcome. A readiness check before the briefing work in Week 5, not pass or fail.$q$)
  on conflict (week_n) do update set theme = excluded.theme, mentor_guide = excluded.mentor_guide, self_assessment = excluded.self_assessment, eval_title = excluded.eval_title, eval_note = excluded.eval_note, updated_at = now();
delete from public.floor_checklist_items where week_n = 4;
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 1, $q$Observing$q$, $q$Described behaviors, not personality labels$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 2, $q$Observing$q$, $q$Noticed cues that someone was open to talking$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 3, $q$Observing$q$, $q$Noticed cues that someone preferred space$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 4, $q$Greeting and approach$q$, $q$Warm, simple greeting to each member$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 5, $q$Greeting and approach$q$, $q$Varied timing and length of conversation$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 6, $q$Greeting and approach$q$, $q$Kept it brief when the cues suggested space$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 7, $q$Reading and adjusting$q$, $q$Responded to verbal and nonverbal feedback$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 8, $q$Reading and adjusting$q$, $q$Respected "not now" without taking it personally$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 9, $q$Reading and adjusting$q$, $q$Connected with members spoken to less, without forcing it$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 10, $q$Staying genuine$q$, $q$Adjusted while staying warm and authentic$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 11, $q$Staying genuine$q$, $q$Did not assume today matches yesterday$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 12, $q$Boundaries$q$, $q$No labels, stereotypes, or predictions$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 13, $q$Boundaries$q$, $q$No forcing conversation$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 14, $q$Boundaries$q$, $q$No coaching, corrections, or unsolicited advice$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 15, $q$Presence and notes$q$, $q$Warm, steady tone and open posture$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 16, $q$Presence and notes$q$, $q$Scanned the room, phone away$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (4, 17, $q$Presence and notes$q$, $q$PushPress notes factual, behaviors not labels$q$);
delete from public.eval_items where week_n = 4;
insert into public.eval_items (week_n, sort, label, detail) values (4, 1, $q$Describes differences$q$, $q$Describes specific ways members differ in how they prefer to communicate, using behaviors rather than labels.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (4, 2, $q$Reads cues$q$, $q$Recognizes cues about when and how to engage, and treats them as clues rather than conclusions.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (4, 3, $q$Adapts genuinely$q$, $q$Adjusts timing, tone, and length of conversation while staying warm and genuine.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (4, 4, $q$Explains why$q$, $q$Can explain why a coach adapts their approach while treating each member as an individual.$q$);

-- Week 5: Building trust and the workout briefing
update public.tasks set sort = sort + 20 where week_n = 5 and sort between 6 and 19 and floor_day is null and title <> 'On the floor this week' and title not like 'Floor guide:%' and title <> 'End-of-week reflection';
delete from public.tasks where week_n = 5 and (floor_day is not null or title like 'Floor guide:%' or title = 'End-of-week reflection');
update public.tasks set title = $q$On the floor this week$q$, details = $q$Communication, relationship building, and your first workout briefings at the whiteboard.$q$, body = $q$**Theme: building trust through communication.** A coach doesn't just tell members what they're doing. They help members understand what they're doing, why they're doing it, and how to approach it successfully.

This week you keep building relationships and you're introduced to presenting the workout at the whiteboard. You begin communicating with the entire class, but you are not responsible for coaching movement or managing the workout. The purpose is to develop your communication skills and start practicing a structured workout briefing.

### Format and daily structure

Keep the four-hour day:

- **Hours 1 to 2:** class observation, member interaction, and your assigned workout briefing.
- **Hours 3 to 4:** study, reflection, briefing preparation, and mentor discussion. Answer each floor day's reflection questions in the portal during this time.

### Day by day

- **Day 1, Observe and understand.** Learn how a coach communicates the workout. Task: write down the structure of your mentor's briefing.
- **Day 2, Prepare and present.** Begin delivering the workout brief. Task: deliver the briefing with mentor support.
- **Day 3, Build confidence and consistency.** Deliver the briefing with minimal assistance. Task: deliver it while your mentor observes.

Read the floor guide before Day 1. It covers the five-part briefing you'll use all week.

### Weekly objectives

- Communicate clearly and confidently with individual members and groups.
- Show active listening and genuine engagement.
- Present a workout in an organized way.
- Explain the workout stimulus, goals, and scaling options.
- Understand how clear communication builds member confidence and trust.

### Important boundaries

- You are presenting the workout, not coaching it.
- No movement corrections or technical instruction.
- No coaching during the workout.
- No independent programming or scaling decisions.
- Your mentor approves all scaling options and stays responsible for coaching, safety, and class management.

### Building trust: what the briefing adds

The curriculum's Weeks 5 and 6 focus on building trust: finding common ground, credibility, and being honest about what you don't know. Your briefing is where members first hear your voice in front of the class, so it is where trust is earned.

- Accuracy builds credibility. Confirm the workout, stimulus, and scaling with your mentor before class.
- If a member asks something outside your role, such as a scaling decision, say "Great question. Let me check with my coach and get back to you." Then follow through.
- Before and after the briefing, keep greeting by name and finding common ground.

### How this connects to the BaseCamp curriculum

Week 5 sits in the Presenter phase (Weeks 1 to 12).

- **Filmed rep:** record the Day 3 briefing and review it with your mentor in hours 3 to 4, looking at eye contact, voice projection, and pacing. Filmed reps are reviewed weekly through Week 6.
- **PushPress:** keep session notes factual, complete, and free of sensitive details. The Week 12 Presenter gate includes a systems check.
- **Every week:** the daily online lesson and homework (homework unlocks next week), the team huddle, and tracking your own six health pillars in the HSN app.
- **Reading:** The Coaching Habit by Michael Bungay Stanier.

### End-of-week outcome

You can explain how clear communication builds member confidence and trust, and you can deliver a clear, accurate workout briefing with appropriate preparation and mentor oversight.

### Where Week 5 fits

1. Week 1: observe the environment
2. Week 2: build familiarity
3. Week 3: understand member goals
4. Week 4: recognize individual differences
5. Week 5: build trust and introduce workout briefings
6. Week 6: member experience and connection assessment
7. Week 7: class structure and preparation$q$, sort = 6 where week_n = 5 and title = 'On the floor this week';
insert into public.tasks (week_n, sort, kind, title, details, body) select 5, 6, 'lesson', $q$On the floor this week$q$, $q$Communication, relationship building, and your first workout briefings at the whiteboard.$q$, $q$**Theme: building trust through communication.** A coach doesn't just tell members what they're doing. They help members understand what they're doing, why they're doing it, and how to approach it successfully.

This week you keep building relationships and you're introduced to presenting the workout at the whiteboard. You begin communicating with the entire class, but you are not responsible for coaching movement or managing the workout. The purpose is to develop your communication skills and start practicing a structured workout briefing.

### Format and daily structure

Keep the four-hour day:

- **Hours 1 to 2:** class observation, member interaction, and your assigned workout briefing.
- **Hours 3 to 4:** study, reflection, briefing preparation, and mentor discussion. Answer each floor day's reflection questions in the portal during this time.

### Day by day

- **Day 1, Observe and understand.** Learn how a coach communicates the workout. Task: write down the structure of your mentor's briefing.
- **Day 2, Prepare and present.** Begin delivering the workout brief. Task: deliver the briefing with mentor support.
- **Day 3, Build confidence and consistency.** Deliver the briefing with minimal assistance. Task: deliver it while your mentor observes.

Read the floor guide before Day 1. It covers the five-part briefing you'll use all week.

### Weekly objectives

- Communicate clearly and confidently with individual members and groups.
- Show active listening and genuine engagement.
- Present a workout in an organized way.
- Explain the workout stimulus, goals, and scaling options.
- Understand how clear communication builds member confidence and trust.

### Important boundaries

- You are presenting the workout, not coaching it.
- No movement corrections or technical instruction.
- No coaching during the workout.
- No independent programming or scaling decisions.
- Your mentor approves all scaling options and stays responsible for coaching, safety, and class management.

### Building trust: what the briefing adds

The curriculum's Weeks 5 and 6 focus on building trust: finding common ground, credibility, and being honest about what you don't know. Your briefing is where members first hear your voice in front of the class, so it is where trust is earned.

- Accuracy builds credibility. Confirm the workout, stimulus, and scaling with your mentor before class.
- If a member asks something outside your role, such as a scaling decision, say "Great question. Let me check with my coach and get back to you." Then follow through.
- Before and after the briefing, keep greeting by name and finding common ground.

### How this connects to the BaseCamp curriculum

Week 5 sits in the Presenter phase (Weeks 1 to 12).

- **Filmed rep:** record the Day 3 briefing and review it with your mentor in hours 3 to 4, looking at eye contact, voice projection, and pacing. Filmed reps are reviewed weekly through Week 6.
- **PushPress:** keep session notes factual, complete, and free of sensitive details. The Week 12 Presenter gate includes a systems check.
- **Every week:** the daily online lesson and homework (homework unlocks next week), the team huddle, and tracking your own six health pillars in the HSN app.
- **Reading:** The Coaching Habit by Michael Bungay Stanier.

### End-of-week outcome

You can explain how clear communication builds member confidence and trust, and you can deliver a clear, accurate workout briefing with appropriate preparation and mentor oversight.

### Where Week 5 fits

1. Week 1: observe the environment
2. Week 2: build familiarity
3. Week 3: understand member goals
4. Week 4: recognize individual differences
5. Week 5: build trust and introduce workout briefings
6. Week 6: member experience and connection assessment
7. Week 7: class structure and preparation$q$ where not exists (select 1 from public.tasks where week_n = 5 and title = 'On the floor this week');
insert into public.tasks (week_n, sort, kind, title, details, body) values (5, 7, 'lesson', $q$Floor guide: Communication and the workout briefing$q$, $q$Read before Day 1. How communication builds trust, and the five-part workout briefing.$q$, $q$This week you learn why communication matters so much and how to deliver an effective workout briefing.

### Part 1: Communication builds trust

A coach's communication shapes how members experience the gym. Keep these principles in mind:

- **Be present:** give members your attention.
- **Listen:** understand what someone is asking before responding.
- **Be clear:** use simple, direct language.
- **Be intentional:** explain the why, not just the what.
- **Be encouraging:** recognize effort and progress genuinely.
- **Follow up:** remember what members share and check in appropriately.

*Think about it:* how can a coach build trust before a member even begins the workout?

### Part 2: Understanding the workout

Before you present a workout, you need to understand it yourself.

- **Workout overview:** movements, reps, rounds, and format.
- **Stimulus:** the intended training effect and intensity, or what the workout should feel like.
- **Goals:** pacing, loading, and expected time.
- **Scaling:** adjustments that preserve the stimulus.

### Part 3: Understanding scaling

Scaling is more than making a workout easier. It helps a member keep the intended stimulus while accounting for their current abilities, experience, or limitations. Ask yourself:

- Does this option maintain the intended stimulus?
- Is the loading appropriate?
- Is the volume manageable?
- Does the time domain still make sense?

Review every scaling decision with your mentor. In Weeks 5 and 6 you present only the options your mentor has approved.

### Part 4: When you don't know

Credibility is built by being accurate and honest. If a member asks something you are not sure of, or something outside your role, such as a scaling choice, don't guess. Say:

*"Great question. Let me check with my coach and get back to you."*

Then follow through. Following through is what builds trust.

### Practice assignment

Before each class, prepare a workout briefing using the five-part framework:

1. Workout overview
2. Stimulus
3. Goals
4. Scaling options
5. Questions

Practice delivering it aloud before you present to the class.

### Takeaway

Your job this week is to help members understand what they are doing, why, and how to approach it, in a way that builds their trust in you. Coaching the workout itself stays with your mentor.$q$);
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 1, 'mc', $q$What is the difference between explaining the workout and explaining its stimulus?$q$, $q$["The workout is the warm-up; the stimulus is the main piece", "The workout is the time cap; the stimulus is the rep scheme", "The workout is what you do; the stimulus is what it should feel like", "The workout is for beginners; the stimulus is for experienced members"]$q$::jsonb from public.tasks where week_n = 5 and title = $q$Floor guide: Communication and the workout briefing$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 2 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 2, 'mc', $q$During your briefing, a member asks whether they can swap one movement for something that isn't on the board. What do you say?$q$, $q$["\"Great question. Let me check with my coach and get back to you.\"", "\"Sure, go ahead and swap in whatever movement feels best for you today.\"", "\"No, sorry, everyone has to do the workout exactly as written.\"", "\"That's probably fine. Just keep the same reps and rounds.\""]$q$::jsonb from public.tasks where week_n = 5 and title = $q$Floor guide: Communication and the workout briefing$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 0 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 3, 'mc', $q$What is the main job of a scaling option?$q$, $q$["To make the workout easier for anyone who feels tired", "To give experienced members a harder version to choose", "To shorten the class when time is running behind", "To keep the intended stimulus for the member today"]$q$::jsonb from public.tasks where week_n = 5 and title = $q$Floor guide: Communication and the workout briefing$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 3 from ins;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 4, 'short', $q$Think about the briefing you delivered on Day 2 or Day 3. Which of the five parts was clearest, which one needs work, and what will you change next time?$q$ from public.tasks where week_n = 5 and title = $q$Floor guide: Communication and the workout briefing$q$;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (5, 8, 'lesson', $q$Floor day 1: Observe and understand$q$, $q$Learn how a coach communicates the workout; map your mentor's briefing$q$, $q$Today you watch how a coach communicates the workout.

- Observe your mentor's complete workout briefing.
- Identify the order in which the information is presented.
- Listen for how the coach explains the stimulus and workout goals.
- Notice how scaling options are communicated.
- Continue greeting members and building relationships.

### Today's task

Write down the structure of your mentor's workout briefing. Compare it with the five-part framework in your floor guide.

### Think about

- What information stood out to you?
- What makes a briefing effective?$q$, 1);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What did the coach communicate that helped members feel prepared?$q$ from public.tasks where week_n = 5 and floor_day = 1;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$In what order did the coach present the information, and why do you think that order works?$q$ from public.tasks where week_n = 5 and floor_day = 1;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (5, 9, 'lesson', $q$Floor day 2: Prepare and present$q$, $q$Begin delivering the workout brief with mentor support$q$, $q$Today you begin delivering the workout brief.

- Prepare the workout briefing before class.
- Review your understanding of the stimulus and scaling with your mentor before class.
- Present the workout overview.
- Explain the intended stimulus and goals.
- Present the mentor-approved scaling options.
- Give members an opportunity to ask questions.

### Today's task

Deliver the workout briefing with mentor support. If a member asks you something outside your role, use the line from your floor guide and follow through.

### Think about

- Was the workout explained accurately?
- Did members have a clear understanding of the workout?
- Why does it matter that you understand the workout yourself before you present it?$q$, 2);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What felt comfortable, and where did you need more confidence?$q$ from public.tasks where week_n = 5 and floor_day = 2;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$Did you communicate the intended stimulus clearly? How do you know?$q$ from public.tasks where week_n = 5 and floor_day = 2;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (5, 10, 'lesson', $q$Floor day 3: Build confidence and consistency$q$, $q$Deliver the briefing with minimal assistance while your mentor observes and films$q$, $q$Today you deliver the briefing with minimal assistance.

- Prepare the briefing independently, then have your mentor review it for accuracy before class.
- Present the complete workout.
- Communicate the stimulus, goals, and scaling options.
- Practice eye contact, voice projection, and pacing.
- Continue engaging with members before and after the briefing.

### Today's task

Deliver the briefing while your mentor observes. This is your filmed rep for the week: record it and review it with your mentor in hours 3 to 4, looking at eye contact, voice projection, and pacing.

### Think about

- How does a good briefing build trust with members?
- How can clear communication build a member's confidence?
- What are two ways to make a whiteboard briefing more engaging?$q$, 3);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$Did your briefing help members understand how to approach the workout?$q$ from public.tasks where week_n = 5 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What improved from your previous briefing, and where could your communication be clearer?$q$ from public.tasks where week_n = 5 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$Watching your filmed briefing, what did you notice about your eye contact, voice projection, and pacing?$q$ from public.tasks where week_n = 5 and floor_day = 3;
insert into public.floor_weeks (week_n, theme, mentor_guide, self_assessment, eval_title, eval_note) values (5, $q$Building trust and the workout briefing$q$, $q$### Your role this week

This week is about helping the intern move from observing communication to confidently presenting information to a group. They begin taking ownership of the whiteboard briefing. Your job is to help them understand the workout, organize their thoughts, and communicate the information clearly. Keep emphasizing that building relationships and trust matters just as much as delivering accurate information.

The structure stays the same: hours 1 to 2 class observation, member interaction, and the assigned briefing; hours 3 to 4 study, reflection, briefing preparation, and mentor discussion. The intern answers each floor day's reflection questions in the portal during hours 3 to 4.

### Before the week begins

- Share the week's workouts early enough for the intern to prepare Days 2 and 3.
- Decide and approve the scaling options the intern may present.
- Tell members the intern will be giving the whiteboard briefing.
- Make sure the intern has read their floor plan and the Week 5 floor guide.
- Arrange to film the Day 3 briefing.

### Model the briefing framework

Have the intern follow this structure:

1. **Workout overview.** What are we doing? Explain movements, format, reps, rounds, and time domain.
2. **Stimulus.** What should this workout feel like? What is the intended training effect?
3. **Goals.** What should members aim to accomplish? Discuss pacing, loading, and expected work duration.
4. **Scaling options.** What adjustments can members make to preserve the intended stimulus?
5. **Questions.** Give members an opportunity to clarify anything before starting.

### Day by day: what to do and ask

**Day 1, Observe and understand.** Deliver your normal workout brief. Think aloud about why you communicate information in a particular order, explain how you determine the stimulus and goals, and show how you handle member questions.

- What information stood out to you?
- How did the coach help members understand the workout?
- What makes a briefing effective?

**Day 2, Prepare and present.** Have the intern prepare the brief and review their understanding of the stimulus and scaling before class. Let them present, observe clarity, organization, confidence, and engagement, and give specific feedback afterward.

- Was the workout explained accurately?
- Did you communicate the intended stimulus?
- Did members have a clear understanding of the workout?

**Day 3, Build confidence and consistency.** Have the intern prepare independently, review accuracy before class, and let them deliver with minimal assistance. Observe their presence, communication, and ability to engage the room. Identify one strength and one area for improvement.

- What improved from your previous briefing?
- Where could your communication be clearer?
- How does a good briefing build trust with members?

### What to watch for

- Overexplaining or giving unnecessary information
- Reading directly from the whiteboard without engaging the room
- Uncertainty about the intended stimulus
- Presenting scaling options without understanding their purpose
- Rushing through questions
- Focusing so much on the workout that member connection is lost

### Boundaries

The intern presents the workout; they do not coach it. No movement corrections, no coaching during the workout, no independent programming or scaling decisions. You approve all scaling options and stay responsible for coaching, safety, and class management.

### Building trust: model credibility

- Show the intern what you do when you don't know an answer. Use the same line you've taught them: "Great question. Let me check with my coach and get back to you." Then follow up.
- Point out how you find common ground with members before and after the briefing.
- If a member asks the intern about scaling, have them redirect to you, and then follow through.

### From the BaseCamp curriculum

- **Weekly rhythm to confirm:** online lesson and homework done, huddle attended, own six pillars tracked in HSN, The Coaching Habit reading on track.
- **Filmed rep:** review the Day 3 briefing clip with the intern in hours 3 to 4. Look at eye contact, voice projection, and pacing.
- **PushPress notes:** check they are factual and complete. The Week 12 Presenter gate includes a systems check.

### Ready for Week 6 if

The intern can deliver a clear, accurate workout briefing with appropriate preparation and mentor oversight. This is not clearance to coach independently.

### Mentor reflection

- Was the intern's briefing accurate and organized?
- Did they stay connected to members while presenting?
- What should they continue practicing in Week 6? Name one strength you observed and one development focus.$q$, false, $q$Ready for Week 6?$q$, $q$Assess at the end of the week. Ready means a clear, accurate briefing with preparation and mentor oversight; it is not clearance to coach independently.$q$)
  on conflict (week_n) do update set theme = excluded.theme, mentor_guide = excluded.mentor_guide, self_assessment = excluded.self_assessment, eval_title = excluded.eval_title, eval_note = excluded.eval_note, updated_at = now();
delete from public.floor_checklist_items where week_n = 5;
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 1, $q$Preparation$q$, $q$Prepared the briefing before class$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 2, $q$Preparation$q$, $q$Reviewed stimulus and scaling with mentor$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 3, $q$Preparation$q$, $q$Practiced aloud$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 4, $q$The five parts$q$, $q$Workout overview: movements, format, reps, rounds, time$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 5, $q$The five parts$q$, $q$Stimulus: what it should feel like$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 6, $q$The five parts$q$, $q$Goals: pacing, loading, expected duration$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 7, $q$The five parts$q$, $q$Scaling: mentor-approved options only$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 8, $q$The five parts$q$, $q$Questions: invited and not rushed$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 9, $q$Accuracy$q$, $q$Workout explained accurately$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 10, $q$Accuracy$q$, $q$Stimulus described correctly$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 11, $q$Delivery$q$, $q$Clear, simple language$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 12, $q$Delivery$q$, $q$Eye contact with the room$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 13, $q$Delivery$q$, $q$Voice projected, steady pace$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 14, $q$Delivery$q$, $q$Not reading from the whiteboard$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 15, $q$Connection$q$, $q$Greeted members before the briefing$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 16, $q$Connection$q$, $q$Connected with members afterward$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 17, $q$Connection$q$, $q$Answered within role; deferred to mentor when unsure$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 18, $q$Boundaries$q$, $q$No movement corrections or technical coaching$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 19, $q$Boundaries$q$, $q$No coaching during the workout$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 20, $q$Boundaries$q$, $q$No independent scaling or programming$q$);
delete from public.eval_items where week_n = 5;
insert into public.eval_items (week_n, sort, label, detail) values (5, 1, $q$Explains the workout$q$, $q$Accurately explains the workout: movements, format, reps, rounds, and time domain.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (5, 2, $q$Stimulus and goals$q$, $q$Describes the intended stimulus and the goals for pacing, loading, and duration.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (5, 3, $q$Scaling options$q$, $q$Presents the mentor-approved scaling options and understands how they preserve the stimulus.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (5, 4, $q$Clear, confident delivery$q$, $q$Communicates clearly and confidently, with eye contact, a projected voice, and a steady pace.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (5, 5, $q$Engages and invites questions$q$, $q$Engages with members and gives them real time to ask questions.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (5, 6, $q$Communication and experience$q$, $q$Can explain how communication influences the member experience and builds trust.$q$);

-- Week 6: Member experience and connection assessment
update public.tasks set sort = sort + 20 where week_n = 6 and sort between 6 and 19 and floor_day is null and title <> 'On the floor this week' and title not like 'Floor guide:%' and title <> 'End-of-week reflection';
delete from public.tasks where week_n = 6 and (floor_day is not null or title like 'Floor guide:%' or title = 'End-of-week reflection');
update public.tasks set title = $q$On the floor this week$q$, details = $q$The member experience, connection in practice, and your Phase 1 assessment, with the briefing every day.$q$, body = $q$**Theme: understanding the impact of connection.** A positive member experience is built through more than a good workout. It comes from feeling welcomed, understood, included, informed, and supported.

Week 6 is an assessment week, and the last week of Phase 1. You keep greeting, connecting, and delivering the approved workout briefing, and you and your mentor look back at how far you've come since Week 1.

### Format and daily structure

- **Hours 1 to 2:** observation, member interactions, and your approved workout briefing.
- **Hours 3 to 4:** study, reflection, mentor discussion, and the Phase 1 assessment.

### Day by day

- **Day 1, Observe the member experience.** Recognize what members experience from arrival through the end of class. Map it, and deliver the workout briefing.
- **Day 2, Demonstrate connection and communication.** Put the skills from Weeks 2 to 5 into practice, and deliver the briefing.
- **Day 3, Reflect and assess.** Evaluate your growth, complete your self-assessment, and meet with your mentor.

Read the floor guide before Day 1.

### Weekly objectives

By the end of Week 6 you can:

1. Recognize the different factors that contribute to a positive member experience.
2. Show consistent, genuine communication with members.
3. Recall and appropriately follow up on details about member goals and motivations.
4. Recognize how different communication styles affect member interactions.
5. Deliver a clear, organized workout briefing that helps members understand the workout and its intended stimulus.
6. Reflect on your own strengths and identify areas for continued development.

### Boundaries for Week 6

You are still developing connection and communication skills. This is an assessment week, and movement coaching does not start here.

- You may greet, engage, and build familiarity with members.
- You may deliver the workout briefing with mentor approval and oversight.
- You may explain the workout, intended stimulus, goals, and mentor-approved scaling options.
- You may not give movement corrections or technical instruction.
- You may not coach members during the workout.
- You may not independently manage class, make programming decisions, or take on coaching responsibilities.

### Phase 1 completion assessment

At the end of the week your mentor reviews your progress in five areas: connection, member understanding, communication, group communication, and self-awareness. On Day 3, before your mentor discussion, you rate yourself on the same five areas in the portal and answer the self-assessment questions. Perfection isn't expected. The question is whether you have a solid foundation to begin learning the structure and preparation behind coaching a class.

### How this connects to the BaseCamp curriculum

Weeks 5 and 6 are about building trust: finding common ground, earning credibility, and saying "I don't know, I'll find out." Week 6 is the last week of weekly filmed reps.

- **Filmed rep:** record a short clip of the Day 2 briefing and review it in hours 3 to 4. Compare it with your Week 3 to 5 reps.
- **PushPress:** keep session notes factual and complete. The Week 12 Presenter gate includes a systems check.
- **Every week:** the daily online lesson and homework (homework unlocks next week), the team huddle, and tracking your own six health pillars in the HSN app.
- **Reading:** The Coaching Habit by Michael Bungay Stanier.

### Looking ahead: Week 7 has two tracks

- **On the floor:** class structure and preparation, meaning how a class is built and prepared before members arrive.
- **Back end:** front of funnel, meaning how a new member finds us. Lead Connector (CRM) intro, and the start of shadowing consultations and Elevate MAP assessments.

Everything you practiced in Weeks 2 to 6 (names, listening, follow-up) carries into consultations and calls, because the same trust is built with a prospective member before they ever walk in. Bring your Week 7 goals from the self-assessment to your first mentor discussion.$q$, sort = 6 where week_n = 6 and title = 'On the floor this week';
insert into public.tasks (week_n, sort, kind, title, details, body) select 6, 6, 'lesson', $q$On the floor this week$q$, $q$The member experience, connection in practice, and your Phase 1 assessment, with the briefing every day.$q$, $q$**Theme: understanding the impact of connection.** A positive member experience is built through more than a good workout. It comes from feeling welcomed, understood, included, informed, and supported.

Week 6 is an assessment week, and the last week of Phase 1. You keep greeting, connecting, and delivering the approved workout briefing, and you and your mentor look back at how far you've come since Week 1.

### Format and daily structure

- **Hours 1 to 2:** observation, member interactions, and your approved workout briefing.
- **Hours 3 to 4:** study, reflection, mentor discussion, and the Phase 1 assessment.

### Day by day

- **Day 1, Observe the member experience.** Recognize what members experience from arrival through the end of class. Map it, and deliver the workout briefing.
- **Day 2, Demonstrate connection and communication.** Put the skills from Weeks 2 to 5 into practice, and deliver the briefing.
- **Day 3, Reflect and assess.** Evaluate your growth, complete your self-assessment, and meet with your mentor.

Read the floor guide before Day 1.

### Weekly objectives

By the end of Week 6 you can:

1. Recognize the different factors that contribute to a positive member experience.
2. Show consistent, genuine communication with members.
3. Recall and appropriately follow up on details about member goals and motivations.
4. Recognize how different communication styles affect member interactions.
5. Deliver a clear, organized workout briefing that helps members understand the workout and its intended stimulus.
6. Reflect on your own strengths and identify areas for continued development.

### Boundaries for Week 6

You are still developing connection and communication skills. This is an assessment week, and movement coaching does not start here.

- You may greet, engage, and build familiarity with members.
- You may deliver the workout briefing with mentor approval and oversight.
- You may explain the workout, intended stimulus, goals, and mentor-approved scaling options.
- You may not give movement corrections or technical instruction.
- You may not coach members during the workout.
- You may not independently manage class, make programming decisions, or take on coaching responsibilities.

### Phase 1 completion assessment

At the end of the week your mentor reviews your progress in five areas: connection, member understanding, communication, group communication, and self-awareness. On Day 3, before your mentor discussion, you rate yourself on the same five areas in the portal and answer the self-assessment questions. Perfection isn't expected. The question is whether you have a solid foundation to begin learning the structure and preparation behind coaching a class.

### How this connects to the BaseCamp curriculum

Weeks 5 and 6 are about building trust: finding common ground, earning credibility, and saying "I don't know, I'll find out." Week 6 is the last week of weekly filmed reps.

- **Filmed rep:** record a short clip of the Day 2 briefing and review it in hours 3 to 4. Compare it with your Week 3 to 5 reps.
- **PushPress:** keep session notes factual and complete. The Week 12 Presenter gate includes a systems check.
- **Every week:** the daily online lesson and homework (homework unlocks next week), the team huddle, and tracking your own six health pillars in the HSN app.
- **Reading:** The Coaching Habit by Michael Bungay Stanier.

### Looking ahead: Week 7 has two tracks

- **On the floor:** class structure and preparation, meaning how a class is built and prepared before members arrive.
- **Back end:** front of funnel, meaning how a new member finds us. Lead Connector (CRM) intro, and the start of shadowing consultations and Elevate MAP assessments.

Everything you practiced in Weeks 2 to 6 (names, listening, follow-up) carries into consultations and calls, because the same trust is built with a prospective member before they ever walk in. Bring your Week 7 goals from the self-assessment to your first mentor discussion.$q$ where not exists (select 1 from public.tasks where week_n = 6 and title = 'On the floor this week');
insert into public.tasks (week_n, sort, kind, title, details, body) values (6, 7, 'lesson', $q$Floor guide: The member experience$q$, $q$Read before Day 1. The five parts of a positive member experience, mapping a class, and following up well.$q$, $q$A member decides how they feel about the gym long before the first rep and long after the last one. The workout matters, and connection is what makes people feel they belong and want to come back.

### Five parts of a positive member experience

- **Welcomed:** greeted by name, acknowledged on arrival.
- **Understood:** someone knows their goals and what matters to them.
- **Included:** their pace, comfort, and communication style are respected.
- **Informed:** they know what the workout is, why, and how to approach it.
- **Supported:** someone follows up, encourages, and keeps promises.

### Mapping the member experience

On Day 1 you will map a class as a member lives it, from arrival to goodbye, while also delivering the workout briefing. Notice that the briefing is part of the member's experience too.

- **Arrival.** Helps: name, eye contact, a warm greeting. Gets in the way: being ignored, an unclear check-in.
- **Before class.** Helps: a quick check-in, information about the workout. Gets in the way: feeling rushed, unclear where to be.
- **Briefing.** Helps: a clear overview, stimulus, scaling, and time for questions. Gets in the way: too much detail, reading the board.
- **During class.** Helps: feeling included and supported. Gets in the way: feeling invisible or compared.
- **After class.** Helps: thanks, goodbye by name, "How did that feel?" Gets in the way: everyone leaves without a word.

### Using what you've learned in Weeks 2 to 5

- **Names and familiarity (Week 2):** use them every day.
- **Goals and motivation (Week 3):** remember why training matters to someone and follow up.
- **Communication styles (Week 4):** adapt timing, tone, and length without labeling people.
- **Briefings and credibility (Week 5):** be clear, accurate, and honest about what you don't know.

### Following up well

- Recall something a member told you and ask about it naturally.
- Keep any "let me check with my coach" promise.
- Keep it genuine, and avoid pressure or intake-style questions.

### Self-awareness

Growth starts with an honest look at yourself. This week you complete a self-assessment. Use specific examples, not general feelings.

- **Strength:** where did you see yourself do well, and what happened?
- **Growth area:** where did you struggle, and what would you try next time?

### Takeaway

A good workout is the beginning. A positive member experience is built from every small moment around it.$q$);
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 1, 'mc', $q$Which part of a positive member experience means someone follows up, encourages, and keeps their promises?$q$, $q$["Welcomed", "Understood", "Informed", "Supported"]$q$::jsonb from public.tasks where week_n = 6 and title = $q$Floor guide: The member experience$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 3 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 2, 'mc', $q$While mapping your Day 1 class, you notice most members leave without anyone saying a word. What would help most at that moment?$q$, $q$["A longer, more detailed workout briefing next time", "Thanks, a goodbye by name, and \"How did that feel?\"", "A reminder at check-in about booking their next class", "More coaching cues during the final round of the workout"]$q$::jsonb from public.tasks where week_n = 6 and title = $q$Floor guide: The member experience$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 1 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 3, 'mc', $q$Last week a member mentioned a big work deadline. What is the best way to follow up?$q$, $q$["Ask about their stress, sleep, and diet in detail", "Leave it alone, since work is a private topic", "Ask naturally how the deadline went", "Suggest to the coach that their program be lighter"]$q$::jsonb from public.tasks where week_n = 6 and title = $q$Floor guide: The member experience$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 2 from ins;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 4, 'short', $q$From your Day 1 experience map, pick one moment. What helped, what got in the way, and what would you do to make it better for members?$q$ from public.tasks where week_n = 6 and title = $q$Floor guide: The member experience$q$;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (6, 8, 'lesson', $q$Floor day 1: Observe the member experience$q$, $q$Map one class from arrival to goodbye and deliver the workout briefing$q$, $q$Today you look at class through a member's eyes, from arrival through the end of class.

- Observe how members are welcomed and acknowledged.
- Notice coach interactions before, during, and after class.
- Identify moments that create connection, confidence, or inclusion.
- Continue greeting members and having appropriate conversations.
- Prepare and deliver the workout briefing at the whiteboard with mentor oversight.

### Today's task: map the member experience

Map one class and note what helped and what got in the way at each moment:

- **Arrival**
- **Before class**
- **Briefing** (your own)
- **During class**
- **After class**

Leave out private or identifying details about members.

### Think about

- What did the coach do before, during, and after class that built connection?
- Which small moment today would a member remember, and why?$q$, 1);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$Describe the member experience from arrival to goodbye. Where did members feel welcomed or included?$q$ from public.tasks where week_n = 6 and floor_day = 1;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What small moment had the biggest positive effect, and what moment could have been better? What would help?$q$ from public.tasks where week_n = 6 and floor_day = 1;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$How clearly did your briefing prepare members? What would you change?$q$ from public.tasks where week_n = 6 and floor_day = 1;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (6, 9, 'lesson', $q$Floor day 2: Demonstrate connection and communication$q$, $q$Put Weeks 2 to 5 into practice; your filmed briefing$q$, $q$Today you put the skills from Weeks 2 to 5 into practice.

- Engage with members naturally and respectfully.
- Show active listening and appropriate follow-up.
- Recognize and adapt to individual communication preferences.
- Prepare and deliver the workout briefing with mentor oversight.

### Today's task

Deliver the workout briefing and reflect on how clearly it prepared members for the session. This is your last weekly filmed rep: record a short clip of today's briefing, review it with your mentor in hours 3 to 4, and compare it with your Week 3 to 5 reps.

### Think about

- What felt natural today, and what felt forced?
- What makes a briefing clear and member-centered?$q$, 2);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$Whom did you follow up with, and what did you remember about them?$q$ from public.tasks where week_n = 6 and floor_day = 2;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$How did you adapt to a member's communication preference?$q$ from public.tasks where week_n = 6 and floor_day = 2;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$How clearly did your briefing prepare members, and what feedback did your mentor give?$q$ from public.tasks where week_n = 6 and floor_day = 2;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (6, 10, 'lesson', $q$Floor day 3: Reflect and assess$q$, $q$Self-assessment, then your Phase 1 discussion with your mentor$q$, $q$Today you look back over the week and the whole of Phase 1.

- Continue member interactions and your approved workout briefing.
- Review your observations and reflections from the week.
- Complete your self-assessment before your mentor discussion: rate yourself on the five Phase 1 areas and answer the end-of-week questions in the portal.
- Discuss strengths, challenges, and areas for improvement with your mentor, who completes the Phase 1 assessment with you.

### Today's task

Identify what you have learned about creating a positive member experience and what you need to keep developing.

### Think about

- What strengths have you seen in yourself since Week 1?
- What do you still need to keep developing?
- What is the biggest change in how you connect with members since Week 1?$q$, 3);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What have you learned about creating a positive member experience?$q$ from public.tasks where week_n = 6 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What did you discuss with your mentor that you want to remember?$q$ from public.tasks where week_n = 6 and floor_day = 3;
insert into public.tasks (week_n, sort, kind, title, details, body) values (6, 11, 'lesson', $q$End-of-week reflection$q$, $q$Complete on Day 3, before your mentor discussion$q$, $q$Rate yourself on the five Phase 1 competencies in the portal, then answer the questions below. Use specific examples, not general feelings, and leave out private details about members. Bring your Week 7 goals to your first Week 7 mentor discussion.

As you look back, also think about the most important thing you have learned about connecting with people.$q$);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$Strength: where did you see yourself do well, and what happened? Give a specific example.$q$ from public.tasks where week_n = 6 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$Growth area: where did you struggle, and what would you try next time?$q$ from public.tasks where week_n = 6 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$What two or three goals do you want to set for Week 7?$q$ from public.tasks where week_n = 6 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 4, 'short', $q$How has your communication changed since Week 1?$q$ from public.tasks where week_n = 6 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 5, 'short', $q$What is one member interaction from Weeks 2 to 6 that taught you something?$q$ from public.tasks where week_n = 6 and title = 'End-of-week reflection' and sort = 11;
insert into public.floor_weeks (week_n, theme, mentor_guide, self_assessment, eval_title, eval_note) values (6, $q$Member experience and connection assessment$q$, $q$### Your focus this week

Evaluate the intern's understanding and consistency across the first five weeks, identify strengths and gaps, and decide whether they are ready to move into the next phase. This is an assessment week. Watch for patterns across the whole week, not one good or bad moment. The weekly objectives and boundaries are in the intern's floor plan.

### Before the week begins

- Review the intern's Week 2 to 5 reflections, notes, and filmed reps so you can speak to growth over time.
- Approve the workout, stimulus, and scaling options for the briefing each day (Days 1 to 3), early enough for the intern to prepare.
- Arrange to film the Day 2 briefing.
- Block time on Day 3 for the full mentor discussion and assessment.
- Open the Phase 1 assessment in the portal, and check that the intern knows to finish their self-assessment before you meet.

### Day by day: what to look for and ask

**Day 1, Observe the member experience.** Mentor evaluates: does the intern recognize the impact of small interactions and details, and is the briefing clear and member-centered? Look for:

- Noticing how members are welcomed and acknowledged
- Noticing coach interactions before, during, and after class
- Naming specific moments that create connection, confidence, or inclusion
- Greeting members and keeping conversations appropriate
- A prepared briefing at the whiteboard, delivered with your oversight

Ask: Which small moment today would a member remember, and why?

**Day 2, Demonstrate connection and communication.** Mentor evaluates: is communication clear, genuine, appropriate, and member-centered? Look for:

- Natural, respectful engagement with members
- Active listening and appropriate follow-up
- Recognizing and adapting to individual communication preferences
- A prepared briefing, delivered with your oversight

Ask: Whom did you follow up with, and what did you remember about them?

**Day 3, Reflect and assess.** Mentor evaluates: can the intern explain and demonstrate the connection principles introduced during Phase 1? Look for:

- Member interactions and the briefing staying consistent on assessment day
- An honest review of the week's observations and reflections
- Willingness to discuss strengths, challenges, and areas for improvement
- A completed self-assessment, with specific examples

Ask: What is the biggest change in how you connect with members since Week 1?

The Week 6 mentor checklist is for after each floor day.

### Phase 1 completion assessment

Rate the intern on the five Phase 1 competencies in the portal: connection, member understanding, communication, group communication, and self-awareness. The goal is a solid foundation for learning the structure and preparation behind coaching a class. Perfection isn't the bar.

### Running the Day 3 discussion

1. Have the intern complete the self-assessment first, before you share your ratings.
2. Compare the two. Where they differ is where the best conversation is.
3. Name specific strengths with examples from Weeks 1 to 6.
4. Agree on two or three development goals for Week 7.
5. Decide readiness together and record it on the Phase 1 assessment.

### Filmed rep

Review the Day 2 briefing clip in hours 3 to 4 and compare it with the Week 3 to 5 reps. Name what has changed in eye contact, voice, pacing, and connection with the room. This is the last weekly filmed rep.

### From the BaseCamp curriculum

- **Weekly rhythm to confirm:** online lesson and homework done, huddle attended, own six pillars tracked in HSN, The Coaching Habit reading on track.
- **PushPress:** check that session notes are factual and complete. The Week 12 Presenter gate includes a systems check.
- **Trust:** Weeks 5 and 6 are about common ground, credibility, and "I don't know, I'll find out." Listen for kept promises.

### Looking ahead: Week 7 has two tracks

Week 7 prepares the intern for the floor (class structure and preparation) and for the back end (front of funnel: Lead Connector CRM intro, and the start of shadowing consultations and Elevate MAP assessments). Everything practiced in Weeks 2 to 6 carries into consultations and calls. Ask the intern to bring their Week 7 goals from the self-assessment to the first mentor discussion.

Phase 1 progression for reference: Week 1 observe the environment, Week 2 build familiarity, Week 3 understand member goals, Week 4 recognize individual differences, Week 5 build trust and introduce workout briefings, Week 6 assess the member experience and connection.

### Mentor reflection

- Which competency has grown the most since Week 2?
- Where does the intern still need support?
- Is the intern ready to learn class structure and the back-end work, and what support do they need?$q$, true, $q$Phase 1 assessment$q$, $q$Rate patterns across the whole week, not one moment. The question is whether the intern has a solid foundation to begin learning the structure and preparation behind coaching a class.$q$)
  on conflict (week_n) do update set theme = excluded.theme, mentor_guide = excluded.mentor_guide, self_assessment = excluded.self_assessment, eval_title = excluded.eval_title, eval_note = excluded.eval_note, updated_at = now();
delete from public.floor_checklist_items where week_n = 6;
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 1, $q$Connection$q$, $q$Greeted members by name within the first few seconds$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 2, $q$Connection$q$, $q$Made rounds with no one skipped, including newer or quieter members$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 3, $q$Connection$q$, $q$Thanked members and said goodbye by name$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 4, $q$Listening and follow-up$q$, $q$Asked open-ended questions and listened to the full answer$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 5, $q$Listening and follow-up$q$, $q$Followed up naturally on something a member shared earlier$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 6, $q$Listening and follow-up$q$, $q$Kept any "let me check with my coach" promise$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 7, $q$Adapting$q$, $q$Noticed cues that someone was open to talking or preferred space$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 8, $q$Adapting$q$, $q$Adjusted timing, tone, and length while staying genuine$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 9, $q$Adapting$q$, $q$Described behaviors, not personality labels$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 10, $q$Briefing: the five parts$q$, $q$Prepared the briefing and reviewed stimulus and scaling with mentor$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 11, $q$Briefing: the five parts$q$, $q$Workout overview: movements, format, reps, rounds, time$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 12, $q$Briefing: the five parts$q$, $q$Stimulus: what it should feel like$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 13, $q$Briefing: the five parts$q$, $q$Goals: pacing, loading, expected duration$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 14, $q$Briefing: the five parts$q$, $q$Scaling: mentor-approved options only$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 15, $q$Briefing: the five parts$q$, $q$Questions: invited and not rushed$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 16, $q$Delivery$q$, $q$Clear, simple language$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 17, $q$Delivery$q$, $q$Eye contact with the room, not reading from the whiteboard$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 18, $q$Delivery$q$, $q$Voice projected, steady pace$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 19, $q$Delivery$q$, $q$Connected with members before and after the briefing$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 20, $q$Boundaries$q$, $q$No movement corrections or technical coaching$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 21, $q$Boundaries$q$, $q$No coaching during the workout$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 22, $q$Boundaries$q$, $q$No independent scaling, programming, or class management$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 23, $q$Boundaries$q$, $q$Answered within role; deferred to mentor when unsure$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 24, $q$Experience map and notes$q$, $q$Day 1: mapped the class from arrival to after class, noting what helped and what got in the way$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 25, $q$Experience map and notes$q$, $q$PushPress notes factual, no sensitive details$q$);
delete from public.eval_items where week_n = 6;
insert into public.eval_items (week_n, sort, label, detail) values (6, 1, $q$Connection$q$, $q$Builds genuine rapport and makes members feel acknowledged.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (6, 2, $q$Member understanding$q$, $q$Recognizes individual goals, motivations, and preferences.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (6, 3, $q$Communication$q$, $q$Listens, communicates clearly, and adjusts appropriately.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (6, 4, $q$Group communication$q$, $q$Delivers an organized and understandable workout briefing.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (6, 5, $q$Self-awareness$q$, $q$Can identify strengths, weaknesses, and opportunities to improve.$q$);

-- Pace edits: Weeks 3-7 summaries
update public.weeks set title = $q$Anatomy of a session$q$, summary = $q$Week 3 teaches what each block of a District H session is for. On the floor you're still not coaching: you'll learn what brings members here and what they're working toward, in their own words, and you'll start writing short session notes in PushPress. That habit is for good.$q$, updated_at = now() where n = 3;
update public.weeks set title = $q$Presence and energy$q$, summary = $q$Week 4 is about being heard and being watchable: how you sound, where you stand, and how you demonstrate. On the floor you'll notice how different members like to connect and practice adjusting without labeling anyone. Presence is a skill you practice, not a personality you either have or don't.$q$, updated_at = now() where n = 4;
update public.weeks set title = $q$Standards and the briefing$q$, summary = $q$Week 5 is when the room first hears your voice. You'll present the workout briefing at the whiteboard while your mentor approves the scaling and runs the class. In the lessons you'll choose your certification and learn exactly what good looks like for the movements you'll coach most.$q$, updated_at = now() where n = 5;
update public.weeks set title = $q$Connection at scale$q$, summary = $q$Week 6 finishes the movement standards and puts them to the test in the demo audit, filmed on yourself. On the floor it's an assessment week: the member experience from arrival to goodbye, your briefing, and a Phase 1 review with your mentor that decides you're ready to start learning to coach a class.$q$, updated_at = now() where n = 6;
update public.weeks set title = $q$The front door of coaching$q$, summary = $q$Every member's relationship with District H starts before they walk in, on a discovery call. Week 7 is about that first conversation: what it's for, how it's structured, what happens after it, and how we debrief it. You'll shadow two discovery calls and one consultation, and you'll see where every lead lives in Lead Connector. On the floor, you'll learn how a class is built and prepared before members arrive, and lead your first warm-ups with your mentor beside you.$q$, updated_at = now() where n = 7;

-- Pace edits: daily lessons that assumed the intern was coaching
update public.tasks set body = replace(body, $q$**On the floor today:** Deliver one warm-up with your mentor beside you. Use every member's name once.

**Check yourself:** Did your warm-up prime the day's main pattern? How could you tell?$q$, $q$**On the floor today:** Watch the warm-up in each session and tell your mentor which job each piece was doing. Use every member's name once.

**Check yourself:** Did today's warm-up prime the day's main pattern? How could you tell?$q$) where week_n = 3 and title = $q$Tuesday: The warm-up's real job$q$;
update public.tasks set body = replace(body, $q$Starting this week, every segment you coach gets a session note in PushPress. That habit is for good.$q$, $q$Starting this week, you write session notes in PushPress: short notes on the members you spoke with now, and a note for every segment you coach once you're coaching. That habit is for good.$q$) where week_n = 3 and title = $q$Friday: Every segment gets a note$q$;
update public.tasks set body = replace(body, $q$**On the floor today:** Write a session note for every segment you touched today. Show your mentor before you leave.$q$, $q$**On the floor today:** Write a short session note on each member you spoke with today: what they shared, in their own words, and what to follow up on. Show your mentor before you leave.$q$) where week_n = 3 and title = $q$Friday: Every segment gets a note$q$;
update public.tasks set body = replace(body, $q$**On the floor today:** Deliver your warm-up instructions at a slower pace than feels natural. Ask your mentor if it sounded slow.$q$, $q$**On the floor today:** Greet and check in every member at a slower pace than feels natural. Ask your mentor if it sounded slow.$q$) where week_n = 4 and title = $q$Monday: Your voice$q$;
update public.tasks set body = replace(body, $q$**On the floor today:** Before you start each block, check your position: can every member see you, and can you see every member?$q$, $q$**On the floor today:** Every time you move during class, check your position: can you see every member, and are you out of the way of the coach's instruction?$q$) where week_n = 4 and title = $q$Tuesday: Where you stand and how you look$q$;
update public.tasks set body = replace(body, $q$**On the floor today:** Use a countdown for every transition today, and start exactly at zero each time.

**Check yourself:** Did any instruction you gave today come out as a question? How did the room respond?$q$, $q$**On the floor today:** Watch how your mentor uses countdowns for transitions. Count how many start exactly at zero, and notice how the room responds when one doesn't.

**Check yourself:** Did anything you said to the room today come out as a question? How did the room respond?$q$) where week_n = 4 and title = $q$Wednesday: Commanding attention$q$;
update public.tasks set body = replace(body, $q$**On the floor today:** Demo the day's main movement once in complete silence, then name one thing to watch for.$q$, $q$**On the floor today:** For your mentor, demo the day's main movement once in complete silence, then name one thing to watch for.$q$) where week_n = 4 and title = $q$Thursday: Demonstration as a skill$q$;

-- Pace edits: filmed reps, huddles, the Week 4 checkpoint, Week 7
update public.tasks set details = $q$Film a short greeting and conversation clip on the floor. Review it with your mentor in hours 3 to 4: pauses, one follow-up, a short reflection back, and no rush to advise.$q$ where week_n = 3 and title = $q$Filmed rep$q$ and kind = 'film';
update public.tasks set details = $q$Film a short clip of yourself on the floor. Write your self-review of your tone, posture, and attention first, then go through it with your mentor on Friday.$q$ where week_n = 4 and title = $q$Filmed rep$q$ and kind = 'film';
update public.tasks set details = $q$Film your Day 3 workout briefing. Write your self-review first (eye contact, voice projection, pacing), then go through it with your mentor.$q$ where week_n = 5 and title = $q$Filmed rep$q$ and kind = 'film';
update public.tasks set details = $q$Film your Day 2 workout briefing and compare it with your Week 3 to 5 clips. Write your self-review first.$q$ where week_n = 6 and title = $q$Filmed rep$q$ and kind = 'film';
update public.tasks set details = $q$Film one warm-up you deliver. Write a self-review against the Presenter rubric, then post it.$q$ where week_n = 7 and title = $q$Filmed rep$q$ and kind = 'film';
update public.tasks set details = $q$Bring one fault you saw this week and how your mentor handled it.$q$ where week_n = 5 and title = $q$Huddle$q$ and kind = 'huddle';
update public.tasks set details = $q$Learn how a class is built and prepared before members arrive, and lead the warm-up with your mentor beside you. Shadow two discovery calls and one consultation or MAP.$q$ where week_n = 7 and title = $q$On the floor this week$q$;
insert into public.tasks (week_n, sort, kind, title, details) select 6, 31, 'film', $q$Demo audit$q$, $q$Every foundational movement, filmed on yourself, with your self-review written before your mentor scores it.$q$ where not exists (select 1 from public.tasks where week_n = 6 and title = 'Demo audit');
update public.tasks set body = replace(body, $q$- **Your Presenter rubric self-score**, next to your mentor's score from the same film. Where the two scores disagree is usually where the best conversation is.$q$, $q$- **Your self-review of your Week 4 clip**, next to your mentor's notes on the same clip. Where the two disagree is usually where the best conversation is.
- **Your floor day reviews** from your mentor, Weeks 1 to 4.$q$) where week_n = 4 and title = $q$Week 4 checkpoint with the GM$q$;

do $$
begin
  if (select count(*) from public.floor_weeks where week_n between 1 and 6) <> 6
     or (select count(*) from public.tasks where floor_day is not null and week_n between 1 and 6) <> 18
     or (select count(*) from public.tasks where week_n between 1 and 6 and title like 'Floor guide:%') <> 6
     or exists (select 1 from public.tasks where week_n between 3 and 7 and kind in ('lesson','film') and (details ilike '%block you own%' or details ilike '%own two blocks%' or details ilike '%warm-up plus one coached block%')) then
    raise exception 'floor content load incomplete';
  end if;
end $$;
commit;
