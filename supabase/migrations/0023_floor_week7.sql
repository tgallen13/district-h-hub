-- Melissa Miller's Week 7 floor practicum: warm-ups, cues, and class
-- preparation. Intern side: floor plan, floor guide with a lesson check, three
-- floor days with reflections (cue log and workout stimulus folded in).
-- Mentor side: mentor guide, after-each-day checklist, end-of-week evaluation,
-- and lesson plans switched on for the week. Safe to re-run.
begin;

-- Week 7: Warm-ups, cues, and class preparation
update public.tasks set sort = sort + 20 where week_n = 7 and sort between 6 and 19 and floor_day is null and title <> 'On the floor this week' and title not like 'Floor guide:%' and title <> 'End-of-week reflection';
delete from public.tasks where week_n = 7 and (floor_day is not null or title like 'Floor guide:%' or title = 'End-of-week reflection');
update public.tasks set details = $q$Lead your first general warm-up, keep a Cue Log, plan 24 hours ahead, and learn the front of the funnel.$q$, body = $q$**Theme: preparing the floor.** A class is built before the first member arrives. The warm-up is where a coach sets the tone, gets members ready, and introduces the cues that will be used through the rest of the session.

Week 7 is the first week you lead part of class. Your mentor chooses and approves a general warm-up, you prepare it, and you lead it. You keep delivering the approved workout briefing, and you start watching how the coach's cues work for the rest of class.

### What's new this week

- You lead the mentor-approved general warm-up.
- You submit a lesson plan for every class you lead, at least 24 hours ahead, and your mentor approves it in the portal before you present.
- You keep a Cue Log: the cues the coach uses for the rest of class and how well they work.
- On Day 3, in semi-private, you go through each member's tablet and their whole plan for the day with them.
- The back end moves to the front of the funnel: how a new member finds us, and a first look at Lead Connector, our CRM.

### Format and daily structure

- **Hours 1 to 2:** observation, member interaction, leading your approved warm-up, and tracking the coach's cues for the rest of class.
- **Hours 3 to 4:** study, reflection, mentor discussion, and the back-end block (front of funnel).
- **Your workout:** you still train. Do a class of your choice and track the stimulus: pacing, loads, intensity, and intention.

### Day by day

- **Day 1, Class structure and preparation.** Watch how your mentor builds and prepares the class, write down its parts and timing, and rehearse tomorrow's warm-up.
- **Day 2, Lead the general warm-up with support.** Lead it with your mentor alongside you.
- **Day 3, Lead the general warm-up with minimal assistance.** Prepare it yourself, lead it while your mentor observes, review your Cue Log, and go through semi-private members' plans with them.

Read the floor guide before Day 1.

### Your lesson plan, 24 hours ahead

Before each class where you present, submit a lesson plan in the portal (the Lesson plans section on your BaseCamp page) at least 24 hours ahead. It covers your general warm-up: the movements and their order, timing, demonstrations, the one key instruction for each, and the purpose of each movement. If you are also giving the briefing, add a short briefing plan. Your mentor evaluates it and marks it approved, approved with changes, or revise and resubmit. Lead only the plan your mentor approves.

Because plans are due 24 hours ahead, the plan for tomorrow's class is due by the start of today's class. Your mentor approves all scaling options, drills, and changes.

### Your workout and the stimulus

The stimulus is what a workout is meant to feel like and the training effect it is meant to create. Ask your mentor for the intended stimulus before you start, then pay attention to:

- **Pacing:** how the effort is spread across the workout.
- **Loads:** the weights or levels you used, and why.
- **Intensity:** how hard it should feel, and how hard it did feel.
- **Intention:** the training effect the workout is meant to create.

Afterward, note whether you met the stimulus and how you know, and how the warm-up prepared you. Your floor day reflections ask for this each day. It feeds straight into the specific warm-up next week and into your briefing.

### Weekly objectives

By the end of Week 7 you can:

1. Describe how a class is structured and prepared before members arrive.
2. Lead a mentor-approved general warm-up clearly and with presence.
3. Use short, clear instructions and demonstrations during the warm-up.
4. Record the cues the coach uses during the rest of class and how members respond.
5. Explain how a new member finds the gym and where Lead Connector (our CRM) fits.
6. Reflect on what worked and what to adjust.

### Boundaries for Week 7

You lead approved warm-ups and observe cues. You are not coaching movement or the workout.

- You may lead the mentor-approved general warm-up, using the instructions and demonstrations approved with your mentor ahead of time.
- Your mentor stays responsible for safety, modifications for limitations, and any movement corrections.
- If you notice a safety concern or a member with a limitation, signal your mentor.
- You may not change the warm-up on the fly, program, scale, or coach the workout.
- You keep observing cues for the rest of class, and you do not coach during the workout.
- Semi-private plan review: you go through the member's tablet plan with them as written. You do not change the plan, programming, or loads. Questions and modifications go to your mentor.
- Back end: observe and learn only. View-only access unless your mentor says otherwise, and no contact with prospective members on your own.

### How this connects to the BaseCamp curriculum

This week's daily lessons cover the front of the funnel: the discovery call, the consultation and Elevate MAP, debriefing with NEPA, and where leads live in Lead Connector. You begin shadowing consultations and Elevate MAP assessments.

- **Why it matters:** the Week 12 Presenter gate includes a filmed warm-up you lead start to finish, and a systems check on member records, session notes, and call logs.
- **Filmed rep:** with your mentor's OK, film your Day 3 general warm-up and write your self-review before you go through it together.
- **PushPress:** keep session notes factual and specific, with no sensitive details.
- **Every week:** the daily online lesson and homework (homework unlocks next week), the team huddle, and tracking your own six health pillars in the HSN app.
- **Reading:** The Coaching Habit by Michael Bungay Stanier.
- **Next:** Week 8 adds the specific warm-up and a records spot-check. Week 9 adds your first coached segments with feedback.

### End-of-week outcome

You can lead a clear general warm-up, explain how a class is built and prepared, describe the cues you saw and how well they worked, and explain how a new member finds the gym.$q$, sort = 6 where week_n = 7 and title = 'On the floor this week';
insert into public.tasks (week_n, sort, kind, title, details, body) select 7, 6, 'lesson', $q$On the floor this week$q$, $q$Lead your first general warm-up, keep a Cue Log, plan 24 hours ahead, and learn the front of the funnel.$q$, $q$**Theme: preparing the floor.** A class is built before the first member arrives. The warm-up is where a coach sets the tone, gets members ready, and introduces the cues that will be used through the rest of the session.

Week 7 is the first week you lead part of class. Your mentor chooses and approves a general warm-up, you prepare it, and you lead it. You keep delivering the approved workout briefing, and you start watching how the coach's cues work for the rest of class.

### What's new this week

- You lead the mentor-approved general warm-up.
- You submit a lesson plan for every class you lead, at least 24 hours ahead, and your mentor approves it in the portal before you present.
- You keep a Cue Log: the cues the coach uses for the rest of class and how well they work.
- On Day 3, in semi-private, you go through each member's tablet and their whole plan for the day with them.
- The back end moves to the front of the funnel: how a new member finds us, and a first look at Lead Connector, our CRM.

### Format and daily structure

- **Hours 1 to 2:** observation, member interaction, leading your approved warm-up, and tracking the coach's cues for the rest of class.
- **Hours 3 to 4:** study, reflection, mentor discussion, and the back-end block (front of funnel).
- **Your workout:** you still train. Do a class of your choice and track the stimulus: pacing, loads, intensity, and intention.

### Day by day

- **Day 1, Class structure and preparation.** Watch how your mentor builds and prepares the class, write down its parts and timing, and rehearse tomorrow's warm-up.
- **Day 2, Lead the general warm-up with support.** Lead it with your mentor alongside you.
- **Day 3, Lead the general warm-up with minimal assistance.** Prepare it yourself, lead it while your mentor observes, review your Cue Log, and go through semi-private members' plans with them.

Read the floor guide before Day 1.

### Your lesson plan, 24 hours ahead

Before each class where you present, submit a lesson plan in the portal (the Lesson plans section on your BaseCamp page) at least 24 hours ahead. It covers your general warm-up: the movements and their order, timing, demonstrations, the one key instruction for each, and the purpose of each movement. If you are also giving the briefing, add a short briefing plan. Your mentor evaluates it and marks it approved, approved with changes, or revise and resubmit. Lead only the plan your mentor approves.

Because plans are due 24 hours ahead, the plan for tomorrow's class is due by the start of today's class. Your mentor approves all scaling options, drills, and changes.

### Your workout and the stimulus

The stimulus is what a workout is meant to feel like and the training effect it is meant to create. Ask your mentor for the intended stimulus before you start, then pay attention to:

- **Pacing:** how the effort is spread across the workout.
- **Loads:** the weights or levels you used, and why.
- **Intensity:** how hard it should feel, and how hard it did feel.
- **Intention:** the training effect the workout is meant to create.

Afterward, note whether you met the stimulus and how you know, and how the warm-up prepared you. Your floor day reflections ask for this each day. It feeds straight into the specific warm-up next week and into your briefing.

### Weekly objectives

By the end of Week 7 you can:

1. Describe how a class is structured and prepared before members arrive.
2. Lead a mentor-approved general warm-up clearly and with presence.
3. Use short, clear instructions and demonstrations during the warm-up.
4. Record the cues the coach uses during the rest of class and how members respond.
5. Explain how a new member finds the gym and where Lead Connector (our CRM) fits.
6. Reflect on what worked and what to adjust.

### Boundaries for Week 7

You lead approved warm-ups and observe cues. You are not coaching movement or the workout.

- You may lead the mentor-approved general warm-up, using the instructions and demonstrations approved with your mentor ahead of time.
- Your mentor stays responsible for safety, modifications for limitations, and any movement corrections.
- If you notice a safety concern or a member with a limitation, signal your mentor.
- You may not change the warm-up on the fly, program, scale, or coach the workout.
- You keep observing cues for the rest of class, and you do not coach during the workout.
- Semi-private plan review: you go through the member's tablet plan with them as written. You do not change the plan, programming, or loads. Questions and modifications go to your mentor.
- Back end: observe and learn only. View-only access unless your mentor says otherwise, and no contact with prospective members on your own.

### How this connects to the BaseCamp curriculum

This week's daily lessons cover the front of the funnel: the discovery call, the consultation and Elevate MAP, debriefing with NEPA, and where leads live in Lead Connector. You begin shadowing consultations and Elevate MAP assessments.

- **Why it matters:** the Week 12 Presenter gate includes a filmed warm-up you lead start to finish, and a systems check on member records, session notes, and call logs.
- **Filmed rep:** with your mentor's OK, film your Day 3 general warm-up and write your self-review before you go through it together.
- **PushPress:** keep session notes factual and specific, with no sensitive details.
- **Every week:** the daily online lesson and homework (homework unlocks next week), the team huddle, and tracking your own six health pillars in the HSN app.
- **Reading:** The Coaching Habit by Michael Bungay Stanier.
- **Next:** Week 8 adds the specific warm-up and a records spot-check. Week 9 adds your first coached segments with feedback.

### End-of-week outcome

You can lead a clear general warm-up, explain how a class is built and prepared, describe the cues you saw and how well they worked, and explain how a new member finds the gym.$q$ where not exists (select 1 from public.tasks where week_n = 7 and title = 'On the floor this week');
insert into public.tasks (week_n, sort, kind, title, details, body) values (7, 7, 'lesson', $q$Floor guide: Warm-ups, cues, and class preparation$q$, $q$Read before Day 1. The shape of a class, leading a general warm-up, reading cues, and the member's plan in semi-private.$q$, $q$The warm-up is the first thing members experience from you as a leader. It gets bodies and minds ready, sets the tone, and introduces the cues the coach will use later in class.

### The shape of a class

Your mentor will show you how District H classes are built. A typical flow:

- **Arrival and check-in:** welcome, names, questions, limitations.
- **Briefing:** what we are doing, why, and how to approach it.
- **General warm-up:** raise temperature and heart rate, move the major joints, get focused.
- **Specific warm-up:** prepare for the day's movements (Week 8).
- **Workout:** the planned training session.
- **Cool-down and goodbye:** recovery, thanks, and "How did that feel?"

Follow your mentor's structure. It may differ from this list.

### Leading a general warm-up

- **Before class:** know the plan, practice it aloud, and check the space and the timing.
- **Position:** stand where everyone can see and hear you. Turn and scan the room.
- **Demonstrate:** show the movement, then lead it with the group.
- **Instructions:** short, clear, one at a time.
- **Voice and presence:** warm, steady, open posture, eye contact (Week 4).
- **Connection:** keep using names and noticing who needs attention (Weeks 2 to 5).

### What a cue is

A cue is a short instruction or demonstration that helps a member do something. This week you only observe cues. You do not correct members. The kinds of cue to look for:

- **Verbal:** a short phrase the coach says.
- **Visual:** the coach demonstrates or points.
- **Spatial:** positioning, markers, or where members stand.
- **Tactile:** touch. Observe only; your mentor decides whether it is used.

### Watching cues: Cue, Response, Effect, Why

Every entry in your Cue Log has four parts:

1. **Cue:** the exact words or demonstration, and who it was for.
2. **Response:** what the member did next.
3. **Effect:** clear change, some change, no change, or unclear.
4. **Why:** was it short, specific, timely, understood, or backed by a demonstration?

Describe what happened. Don't judge the coach or the member.

### The front of the funnel

The back end starts before a person ever walks in. This week you learn how a new member finds us and where Lead Connector fits. You observe only, with view-only access unless your mentor says otherwise, and you keep prospective members' information private. Notice how the first conversation connects to the member experience you mapped in Week 6.

### Semi-private: going through the member's plan

On Day 3, in semi-private sessions, you go through each member's tablet and their whole plan for the day with them.

- Open the tablet and read the whole plan before you speak to the member.
- Walk them through it in order: what is planned, the flow of the day, the loads, and the goal for the session.
- Ask how they feel today and whether they have questions or limitations. Then listen.
- Use what you know about their goals (Week 3) and how they like to communicate (Week 4).
- Go through the plan as written. Do not change it. Send any change or modification to your mentor.
- Keep the member's information private.

*Think about it:* how does going through the whole plan together help a member feel prepared and cared for?

### Writing it ahead, and learning the stimulus by doing

Submit your lesson plan at least 24 hours before class so your mentor can evaluate and approve it. Be specific about movements, order, timing, and the purpose of each part, and plan your demonstration and the one short instruction you will give for each movement.

The stimulus is the intended training effect of a workout. Meeting it means doing the workout in a way that delivers that effect, not just finishing it. Ask your mentor for the intended stimulus before you start, and compare afterward. Use what you learn to connect the warm-up to the workout, and to judge whether the coach's cues helped members meet the stimulus.

### Takeaway

A good warm-up is prepared before class and led with clear, simple instructions. A good observer records what happened and what it did.$q$);
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 1, 'mc', $q$What is the general warm-up for?$q$, $q$["Teaching the technique for the day's main lift", "Raising temperature and heart rate, moving the major joints, and getting focused", "Testing which members need their workout scaled", "Filling time until late members arrive"]$q$::jsonb from public.tasks where week_n = 7 and title = $q$Floor guide: Warm-ups, cues, and class preparation$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 1 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 2, 'mc', $q$Partway through your Day 2 warm-up, a member tells you their shoulder is bothering them on arm circles. What do you do?$q$, $q$["Swap in a different shoulder movement for the whole group", "Show them a modified version you have seen before", "Signal your mentor and keep leading the approved warm-up", "Tell them to skip the warm-up and rest until the workout"]$q$::jsonb from public.tasks where week_n = 7 and title = $q$Floor guide: Warm-ups, cues, and class preparation$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 2 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 3, 'mc', $q$Which Cue Log entry is written the way the floor guide asks?$q$, $q$["Great cue from the coach, really effective with everyone", "Coach was too quiet, so most members probably missed it", "Squats looked better in the second round after some coaching", "\"Chest up\" to Sam on the front squat; Sam lifted his chest on the next rep; clear change; short and timely"]$q$::jsonb from public.tasks where week_n = 7 and title = $q$Floor guide: Warm-ups, cues, and class preparation$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 3 from ins;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 4, 'short', $q$Think about the warm-up you will lead this week. Which movement will be hardest for you to demonstrate and explain in one short instruction, and how will you prepare for it?$q$ from public.tasks where week_n = 7 and title = $q$Floor guide: Warm-ups, cues, and class preparation$q$;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (7, 8, 'lesson', $q$Floor day 1: Class structure and preparation$q$, $q$See how a class is built and prepared, and rehearse your first warm-up$q$, $q$Today you learn how a class is built and prepared, and you get ready to lead your first warm-up.

- Watch how your mentor prepares the class: whiteboard, equipment, space, and the warm-up plan.
- Write down the parts of the class and their approximate timing.
- Watch your mentor's general warm-up from start to finish. Note how it is organized and which cues are used.
- Go over tomorrow's mentor-approved general warm-up and rehearse it.
- Start your Cue Log for the rest of class.
- Keep delivering the approved workout briefing.

### Back end (hours 3 to 4)

Front of funnel overview: how a new member finds us, and a first look at Lead Connector. View only.

### Today's task

Write down the structure of today's class and start your Cue Log. Ask your mentor for the intended stimulus before your own workout.

### Think about

- Which part of the preparation would members never see, and what would they notice if it were skipped?$q$, 1);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What did the preparation before class change about how the class felt?$q$ from public.tasks where week_n = 7 and floor_day = 1;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$List the parts of today's class and their approximate timing.$q$ from public.tasks where week_n = 7 and floor_day = 1;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$Your workout today: what was the intended stimulus, did you meet it, and how do you know?$q$ from public.tasks where week_n = 7 and floor_day = 1;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (7, 9, 'lesson', $q$Floor day 2: Lead the general warm-up with support$q$, $q$Lead the approved general warm-up with your mentor alongside you$q$, $q$Today you lead the general warm-up with your mentor alongside you.

- Prepare the approved general warm-up before class and practice it aloud.
- Lead the general warm-up with your mentor nearby.
- Use short, clear instructions and demonstrate each movement.
- Scan the room and keep members engaged.
- Track the cues the coach uses for the rest of class and how members respond.

### Back end (hours 3 to 4)

Shadow a consultation or Elevate MAP assessment if one is scheduled. Observe only. If none is scheduled, go through a sample lead record with your mentor.

### Today's task

Deliver the general warm-up with your mentor's support and add to your Cue Log. Submit tomorrow's lesson plan before today's class if you haven't already.

### Think about

- Where did you stand, and could every member see and hear you?
- Which instruction landed first time, and which one did you have to repeat?$q$, 2);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What felt comfortable about leading, and where did you need more confidence?$q$ from public.tasks where week_n = 7 and floor_day = 2;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$Pick one cue from your log today and write it up: cue, response, effect, and why.$q$ from public.tasks where week_n = 7 and floor_day = 2;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$Your workout today: how did your pacing and loads compare with the intended stimulus, and how did the warm-up prepare you for it?$q$ from public.tasks where week_n = 7 and floor_day = 2;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (7, 10, 'lesson', $q$Floor day 3: Lead the general warm-up with minimal assistance$q$, $q$Prepare and lead it yourself, review your Cue Log, and go through semi-private plans$q$, $q$Today you prepare and lead the general warm-up with minimal assistance, then look back at your cue observations.

- Prepare the general warm-up on your own and go over it with your mentor before class.
- Lead the full general warm-up while your mentor observes.
- Practice eye contact, voice projection, pacing, and positioning.
- Keep tracking cues for the rest of class.
- Look back at your Cue Log across all three days and pick three cues to discuss with your mentor.
- **Semi-private:** go through each member's tablet and walk them through their whole plan for the day, as written. Send any change or modification question to your mentor.

### Back end (hours 3 to 4)

Debrief what you saw at the front of the funnel. Compare a prospective member's first experience with a member's experience in class.

### Today's task

Deliver the general warm-up while your mentor observes, bring three cues to discuss, and go through members' plans in semi-private. With your mentor's OK, film the warm-up for your filmed rep.

### Think about

- How would meeting today's stimulus look different for a member at another level?$q$, 3);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$Which cue worked best this week, and what did you see that told you?$q$ from public.tasks where week_n = 7 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$In your semi-private plan reviews, what did members ask, and what helped you explain the plan clearly?$q$ from public.tasks where week_n = 7 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$Your workout today: did you meet the stimulus? What did meeting it, or missing it, teach you?$q$ from public.tasks where week_n = 7 and floor_day = 3;
insert into public.floor_weeks (week_n, theme, mentor_guide, self_assessment, eval_title, eval_note, lesson_plans) values (7, $q$Warm-ups, cues, and class preparation$q$, $q$### Your role this week

The intern begins to lead: the general warm-up you choose and approve. They also track the cues you use for the rest of class and how members respond. Help them understand how a class is built, give them a warm-up they can lead well, and teach them to see whether a cue works. The intern's floor plan has the day-by-day detail; this guide covers your side.

### Before the week begins

- Choose the general warm-up the intern will lead and share it early enough for them to practice.
- Approve every movement, demonstration, and instruction they will use.
- Tell the other coaches that the intern will lead the warm-up and may ask about cues.
- Schedule a consultation or Elevate MAP assessment the intern can shadow on Day 2, and set up view-only Lead Connector access.
- Agree how you will return lesson-plan feedback within 24 hours of each submission. Plans arrive in the Lesson plans section on this page.
- Tell the intern which class workout they will do and share its intended stimulus.
- Decide whether you will film Day 3 (optional). It counts as their filmed rep.

### Day by day

**Day 1, Class structure and preparation.** Let them watch you prepare (whiteboard, equipment, space, warm-up plan) and your warm-up start to finish, then rehearse tomorrow's warm-up with you. Back end: the front of funnel overview, view only. You're evaluating: do they understand how class is built and prepared, and are they noticing cues and their effect? Ask: "What did the preparation before class change about how the class felt?"

**Day 2, Lead with support.** Stay close while they lead. Look for practice aloud beforehand, short instructions, a demonstration of each movement, and a scan of the room. Back end: they shadow the consultation or MAP you scheduled, or go through a sample lead record with you. You're evaluating: is the warm-up clear, organized, and member-centered, and are their cue notes specific? Ask: "What felt comfortable about leading, and where did you need more confidence?"

**Day 3, Lead with minimal assistance.** They prepare on their own and go over it with you before class, then lead while you observe. They review their Cue Log and bring three cues to discuss, and they do the semi-private plan reviews. Back end: debrief the front of the funnel against the member experience in class. You're evaluating: can they lead a clear warm-up and explain why certain cues worked? Ask: "Which cue worked best, and what did you see that told you?"

After each day, fill in the floor day review on this page.

### Teaching cue observation

Help the intern record cues as evidence, not opinion.

1. **Cue:** what exactly did the coach say or show, and to whom?
2. **Response:** what did the member do next?
3. **Effect:** clear change, some change, no change, or unclear?
4. **Why:** was it short, specific, timely, and understood? Was there a demonstration?
5. **Debrief by asking before telling:** "What did you see?" and "What makes you say that?"

Tell the intern why you chose a cue. Say it out loud so they can hear the thinking behind it.

### Semi-private plan review

On Day 3 the intern goes through each semi-private member's tablet and whole plan for the day with them.

- Tell them which members they will review with, and share anything they should know first.
- Sit in on the first review. Let the intern lead, and step in only for safety or plan changes.
- Look for: the whole plan covered in order, listening to the member, limitations asked about, and no changes to the plan.
- Debrief by asking what the member asked, and what helped them explain the plan clearly.

### Lesson plan evaluation (due 24 hours ahead)

The intern submits a lesson plan at least 24 hours before each class they present. Evaluate it in time for them to revise, and approve it before they lead. The portal form checks:

- Submitted at least 24 hours before class.
- Warm-up appropriate for the class and the workout.
- Movements, order, and timing make sense.
- Instructions are short and clear, and demonstrations are planned.
- The purpose of each movement is stated.
- The safety and limitations plan is sound: signal the mentor.
- Stays within approved boundaries, with no on-the-fly changes.

Decide: approved, approved with changes, or revise and resubmit. Name what is strong and one thing to change. Ask before telling.

### Stimulus debrief

The intern still does the workout. Share the intended stimulus before class, then debrief afterward:

- What was the intended stimulus, in your own words?
- How did your pacing and loads compare with the intention?
- Did you meet the stimulus? How do you know?
- How would meeting the stimulus look different for a member at another level?
- How did the warm-up prepare you for the workout?

### What to watch for

- Rushing, or reading from the plan instead of leading the room.
- Standing where members can't all see or hear.
- Giving too many instructions at once.
- Changing the warm-up on the fly, or correcting movement beyond the approved plan.
- Vague cue notes ("good cue") with no member response recorded.
- Judging the coach instead of describing what happened.

### Boundaries

The intern may lead the approved general warm-up using the instructions and demonstrations you approved. You stay responsible for safety, modifications for limitations, and any movement corrections. They may not change the warm-up on the fly, program, scale, or coach the workout, and on the back end they observe only, with no contact with prospective members on their own.

### Ready for Week 8 if

The intern can lead a clear general warm-up with minimal help and describe cues and their effect using evidence.

### Your end-of-week evaluation

Rate the six items below for the whole week. Use the strengths, development, and next-focus boxes for your mentor reflection: what the intern is doing well when leading, which cues they read accurately and which they missed, and what they should practice in Week 8.$q$, false, $q$Ready for Week 8?$q$, $q$Rate the whole week. Ready for Week 8 means the intern can lead a clear general warm-up with minimal help and describe cues and their effect using evidence.$q$, true)
  on conflict (week_n) do update set theme = excluded.theme, mentor_guide = excluded.mentor_guide, self_assessment = excluded.self_assessment, eval_title = excluded.eval_title, eval_note = excluded.eval_note, lesson_plans = excluded.lesson_plans, updated_at = now();
delete from public.floor_checklist_items where week_n = 7;
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 1, $q$Preparation$q$, $q$Lesson plan submitted at least 24 hours ahead and approved$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 2, $q$Preparation$q$, $q$Practiced the warm-up aloud before class$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 3, $q$Preparation$q$, $q$Checked the space, equipment, and timing before members arrived$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 4, $q$Leading the general warm-up$q$, $q$Stood where every member could see and hear$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 5, $q$Leading the general warm-up$q$, $q$Demonstrated each movement, then led it with the group$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 6, $q$Leading the general warm-up$q$, $q$Gave short, clear instructions, one at a time$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 7, $q$Leading the general warm-up$q$, $q$Scanned the room and kept members engaged$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 8, $q$Leading the general warm-up$q$, $q$Used eye contact, a projected voice, and a steady pace$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 9, $q$Leading the general warm-up$q$, $q$Used members' names and noticed who needed attention$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 10, $q$Cue Log$q$, $q$Recorded the exact cue and who it was for$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 11, $q$Cue Log$q$, $q$Recorded the member's response and the effect$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 12, $q$Cue Log$q$, $q$Described what happened without judging the coach or the member$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 13, $q$Workout and stimulus$q$, $q$Asked for the intended stimulus before the workout$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 14, $q$Workout and stimulus$q$, $q$Tracked pacing, loads, intensity, and intention$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 15, $q$Semi-private plan review (Day 3)$q$, $q$Read the whole plan before speaking to the member$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 16, $q$Semi-private plan review (Day 3)$q$, $q$Walked through the plan in order: flow, loads, and goal$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 17, $q$Semi-private plan review (Day 3)$q$, $q$Asked how the member felt and about limitations, then listened$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 18, $q$Semi-private plan review (Day 3)$q$, $q$Made no changes; sent questions to the mentor$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 19, $q$Back end$q$, $q$Observed only, with view-only access$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 20, $q$Back end$q$, $q$Kept prospective members' information private$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 21, $q$Boundaries$q$, $q$Led only the approved plan, with no on-the-fly changes$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 22, $q$Boundaries$q$, $q$Signaled the mentor for any safety concern or limitation$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 23, $q$Boundaries$q$, $q$No movement corrections, scaling, or coaching during the workout$q$);
delete from public.eval_items where week_n = 7;
insert into public.eval_items (week_n, sort, label, detail) values (7, 1, $q$Class structure$q$, $q$Describes how a class is structured and prepared.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (7, 2, $q$Leading the warm-up$q$, $q$Leads the general warm-up clearly and with presence.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (7, 3, $q$Instructions and demonstrations$q$, $q$Uses short, clear instructions and demonstrations.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (7, 4, $q$Cue observation$q$, $q$Records cues and member responses with specific evidence.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (7, 5, $q$Front of the funnel$q$, $q$Explains how a new member finds the gym and where the CRM fits.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (7, 6, $q$Boundaries$q$, $q$Stays within the approved plan and boundaries.$q$);
update public.weeks set summary = $q$Every member's relationship with District H starts before they walk in, on a discovery call. Week 7 is about that first conversation: what it's for, how it's structured, what happens after it, and how we debrief it. You'll shadow two discovery calls and one consultation, and you'll see where every lead lives in Lead Connector. On the floor, you'll learn how a class is built and prepared before members arrive, and lead your first general warm-ups, planned 24 hours ahead and approved by your mentor.$q$, updated_at = now() where n = 7;
update public.tasks set details = $q$With your mentor's OK, film your Day 3 general warm-up. Write your self-review against the Presenter rubric first, then go through it together.$q$ where week_n = 7 and kind = 'film' and title = 'Filmed rep';

do $$
begin
  if not exists (select 1 from public.floor_weeks where week_n = 7 and lesson_plans)
     or (select count(*) from public.tasks where floor_day is not null and week_n = 7) <> 3
     or (select count(*) from public.tasks where week_n = 7 and title like 'Floor guide:%') <> 1
     or (select count(*) from public.tasks where week_n = 7 and title = 'On the floor this week' and sort = 6 and length(body) > 1000) <> 1 then
    raise exception 'week 7 floor content load incomplete';
  end if;
end $$;
commit;
