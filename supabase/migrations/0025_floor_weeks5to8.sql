-- Melissa Miller's Week 8 floor practicum (specific warm-ups and cue
-- effectiveness), her later Week 7 documents (her mentor checklist and
-- end-of-week reflection), and her workout-and-stimulus tracking carried back
-- into Weeks 5 and 6. Rebuilds the floor block of Weeks 5 to 8. Safe to re-run.
begin;

-- Week 5: Building trust and the workout briefing
update public.tasks set sort = sort + 20 where week_n = 5 and sort between 6 and 19 and floor_day is null and title <> 'On the floor this week' and title not like 'Floor guide:%' and title <> 'End-of-week reflection';
delete from public.tasks where week_n = 5 and (floor_day is not null or title like 'Floor guide:%' or title = 'End-of-week reflection');
update public.tasks set details = $q$Communication, relationship building, and your first workout briefings at the whiteboard.$q$, body = $q$**Theme: building trust through communication.** A coach doesn't just tell members what they're doing. They help members understand what they're doing, why they're doing it, and how to approach it successfully.

This week you keep building relationships and you're introduced to presenting the workout at the whiteboard. You begin communicating with the entire class, but you are not responsible for coaching movement or managing the workout. The purpose is to develop your communication skills and start practicing a structured workout briefing.

### Format and daily structure

Keep the four-hour day:

- **Hours 1 to 2:** class observation, member interaction, and your assigned workout briefing.
- **Hours 3 to 4:** study, reflection, briefing preparation, and mentor discussion. Answer each floor day's reflection questions in the portal during this time.
- **Your workout:** you still train. Do a class of your choice and track the stimulus: pacing, loads, intensity, and intention.

### Day by day

- **Day 1, Observe and understand.** Learn how a coach communicates the workout. Task: write down the structure of your mentor's briefing.
- **Day 2, Prepare and present.** Begin delivering the workout brief. Task: deliver the briefing with mentor support.
- **Day 3, Build confidence and consistency.** Deliver the briefing with minimal assistance. Task: deliver it while your mentor observes.

Read the floor guide before Day 1. It covers the five-part briefing you'll use all week.

### Your workout and the stimulus

You still train. Do a class of your choice and pay attention to the stimulus: what the workout is meant to feel like and why. Ask your mentor for the intended stimulus before you start, then notice:

- **Pacing:** how the effort is spread across the workout.
- **Loads:** the weights or levels you used, and why.
- **Intensity:** how hard it should feel, and how hard it did feel.
- **Intention:** the training effect the workout is meant to create.

Afterward, note whether you met the stimulus and how you know. Meeting it means doing the workout in a way that delivers its intended effect, not just finishing it. Feeling the stimulus from the inside is what makes the stimulus part of your briefing accurate.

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
- **Your workout:** you still train. Do a class of your choice and track the stimulus: pacing, loads, intensity, and intention.

### Day by day

- **Day 1, Observe and understand.** Learn how a coach communicates the workout. Task: write down the structure of your mentor's briefing.
- **Day 2, Prepare and present.** Begin delivering the workout brief. Task: deliver the briefing with mentor support.
- **Day 3, Build confidence and consistency.** Deliver the briefing with minimal assistance. Task: deliver it while your mentor observes.

Read the floor guide before Day 1. It covers the five-part briefing you'll use all week.

### Your workout and the stimulus

You still train. Do a class of your choice and pay attention to the stimulus: what the workout is meant to feel like and why. Ask your mentor for the intended stimulus before you start, then notice:

- **Pacing:** how the effort is spread across the workout.
- **Loads:** the weights or levels you used, and why.
- **Intensity:** how hard it should feel, and how hard it did feel.
- **Intention:** the training effect the workout is meant to create.

Afterward, note whether you met the stimulus and how you know. Meeting it means doing the workout in a way that delivers its intended effect, not just finishing it. Feeling the stimulus from the inside is what makes the stimulus part of your briefing accurate.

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
- What makes a briefing effective?

### Your workout

Ask your mentor for the intended stimulus before you train, then notice your pacing, loads, intensity, and intention.$q$, 1);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What did the coach communicate that helped members feel prepared?$q$ from public.tasks where week_n = 5 and floor_day = 1;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$In what order did the coach present the information, and why do you think that order works?$q$ from public.tasks where week_n = 5 and floor_day = 1;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$Your workout today: what was the intended stimulus, did you meet it, and how do you know?$q$ from public.tasks where week_n = 5 and floor_day = 1;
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
- Why does it matter that you understand the workout yourself before you present it?

### Your workout

Ask your mentor for the intended stimulus before you train, then notice your pacing, loads, intensity, and intention.$q$, 2);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What felt comfortable, and where did you need more confidence?$q$ from public.tasks where week_n = 5 and floor_day = 2;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$Did you communicate the intended stimulus clearly? How do you know?$q$ from public.tasks where week_n = 5 and floor_day = 2;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$Your workout today: how did your pacing and loads compare with the intended stimulus?$q$ from public.tasks where week_n = 5 and floor_day = 2;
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
- What are two ways to make a whiteboard briefing more engaging?

### Your workout

Ask your mentor for the intended stimulus before you train, then notice your pacing, loads, intensity, and intention.$q$, 3);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$Did your briefing help members understand how to approach the workout?$q$ from public.tasks where week_n = 5 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What improved from your previous briefing, and where could your communication be clearer?$q$ from public.tasks where week_n = 5 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$Watching your filmed briefing, what did you notice about your eye contact, voice projection, and pacing?$q$ from public.tasks where week_n = 5 and floor_day = 3;
insert into public.floor_weeks (week_n, theme, mentor_guide, self_assessment, eval_title, eval_note, lesson_plans) values (5, $q$Building trust and the workout briefing$q$, $q$### Your role this week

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

### Stimulus debrief

The intern still trains. Tell them which class workout they will do, share the intended stimulus before class, and debrief afterward:

- What was the intended stimulus, in your own words?
- How did your pacing and loads compare with the intention?
- Did you meet the stimulus? How do you know?
- How would meeting the stimulus look different for a member at another level?
- How does knowing the stimulus from the inside change how you brief it?

### From the BaseCamp curriculum

- **Weekly rhythm to confirm:** online lesson and homework done, huddle attended, own six pillars tracked in HSN, The Coaching Habit reading on track.
- **Filmed rep:** review the Day 3 briefing clip with the intern in hours 3 to 4. Look at eye contact, voice projection, and pacing.
- **PushPress notes:** check they are factual and complete. The Week 12 Presenter gate includes a systems check.

### Ready for Week 6 if

The intern can deliver a clear, accurate workout briefing with appropriate preparation and mentor oversight. This is not clearance to coach independently.

### Mentor reflection

- Was the intern's briefing accurate and organized?
- Did they stay connected to members while presenting?
- What should they continue practicing in Week 6? Name one strength you observed and one development focus.$q$, false, $q$Ready for Week 6?$q$, $q$Assess at the end of the week. Ready means a clear, accurate briefing with preparation and mentor oversight; it is not clearance to coach independently.$q$, false)
  on conflict (week_n) do update set theme = excluded.theme, mentor_guide = excluded.mentor_guide, self_assessment = excluded.self_assessment, eval_title = excluded.eval_title, eval_note = excluded.eval_note, lesson_plans = excluded.lesson_plans, updated_at = now();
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
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 21, $q$Workout and stimulus$q$, $q$Completed the workout and tracked the stimulus$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (5, 22, $q$Workout and stimulus$q$, $q$Can explain what meeting the stimulus means$q$);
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
update public.tasks set details = $q$The member experience, connection in practice, and your Phase 1 assessment, with the briefing every day.$q$, body = $q$**Theme: understanding the impact of connection.** A positive member experience is built through more than a good workout. It comes from feeling welcomed, understood, included, informed, and supported.

Week 6 is an assessment week, and the last week of Phase 1. You keep greeting, connecting, and delivering the approved workout briefing, and you and your mentor look back at how far you've come since Week 1.

### Format and daily structure

- **Hours 1 to 2:** observation, member interactions, and your approved workout briefing.
- **Hours 3 to 4:** study, reflection, mentor discussion, and the Phase 1 assessment.
- **Your workout:** you still train. Do a class of your choice and track the stimulus: pacing, loads, intensity, and intention.

### Day by day

- **Day 1, Observe the member experience.** Recognize what members experience from arrival through the end of class. Map it, and deliver the workout briefing.
- **Day 2, Demonstrate connection and communication.** Put the skills from Weeks 2 to 5 into practice, and deliver the briefing.
- **Day 3, Reflect and assess.** Evaluate your growth, complete your self-assessment, and meet with your mentor.

Read the floor guide before Day 1.

### Your workout and the stimulus

You still train. Do a class of your choice and pay attention to the stimulus: what the workout is meant to feel like and why. Ask your mentor for the intended stimulus before you start, then notice:

- **Pacing:** how the effort is spread across the workout.
- **Loads:** the weights or levels you used, and why.
- **Intensity:** how hard it should feel, and how hard it did feel.
- **Intention:** the training effect the workout is meant to create.

Afterward, note whether you met the stimulus and how you know. Meeting it means doing the workout in a way that delivers its intended effect, not just finishing it. Feeling the stimulus from the inside is what makes the stimulus part of your briefing accurate.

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
- **Your workout:** you still train. Do a class of your choice and track the stimulus: pacing, loads, intensity, and intention.

### Day by day

- **Day 1, Observe the member experience.** Recognize what members experience from arrival through the end of class. Map it, and deliver the workout briefing.
- **Day 2, Demonstrate connection and communication.** Put the skills from Weeks 2 to 5 into practice, and deliver the briefing.
- **Day 3, Reflect and assess.** Evaluate your growth, complete your self-assessment, and meet with your mentor.

Read the floor guide before Day 1.

### Your workout and the stimulus

You still train. Do a class of your choice and pay attention to the stimulus: what the workout is meant to feel like and why. Ask your mentor for the intended stimulus before you start, then notice:

- **Pacing:** how the effort is spread across the workout.
- **Loads:** the weights or levels you used, and why.
- **Intensity:** how hard it should feel, and how hard it did feel.
- **Intention:** the training effect the workout is meant to create.

Afterward, note whether you met the stimulus and how you know. Meeting it means doing the workout in a way that delivers its intended effect, not just finishing it. Feeling the stimulus from the inside is what makes the stimulus part of your briefing accurate.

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
- Which small moment today would a member remember, and why?

### Your workout

Ask your mentor for the intended stimulus before you train, then notice your pacing, loads, intensity, and intention.$q$, 1);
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
- What makes a briefing clear and member-centered?

### Your workout

Ask your mentor for the intended stimulus before you train, then notice your pacing, loads, intensity, and intention.$q$, 2);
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
- What is the biggest change in how you connect with members since Week 1?

### Your workout

Ask your mentor for the intended stimulus before you train, then notice your pacing, loads, intensity, and intention.$q$, 3);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What have you learned about creating a positive member experience?$q$ from public.tasks where week_n = 6 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What did you discuss with your mentor that you want to remember?$q$ from public.tasks where week_n = 6 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$Your workout today: did you meet the stimulus? How do you know?$q$ from public.tasks where week_n = 6 and floor_day = 3;
insert into public.tasks (week_n, sort, kind, title, details, body) values (6, 11, 'lesson', $q$End-of-week reflection$q$, $q$Phase 1 look back. Answer on Day 3, after your self-assessment$q$, $q$First, complete your self-assessment further down this page: rate yourself on the five Phase 1 competencies, then name a strength with a specific example, a growth area and what you will try next, and two or three goals for Week 7. Do it before your Day 3 mentor discussion, so your mentor sees your view before sharing theirs.

Then look back on Phase 1 with these questions. Use specific examples and leave out private details about members.$q$);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$How has your communication changed since Week 1?$q$ from public.tasks where week_n = 6 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What is one member interaction from Weeks 2 to 6 that taught you something?$q$ from public.tasks where week_n = 6 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$What is the most important thing you have learned about connecting with people?$q$ from public.tasks where week_n = 6 and title = 'End-of-week reflection' and sort = 11;
insert into public.floor_weeks (week_n, theme, mentor_guide, self_assessment, eval_title, eval_note, lesson_plans) values (6, $q$Member experience and connection assessment$q$, $q$### Your focus this week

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

### Stimulus debrief

The intern still trains. Tell them which class workout they will do, share the intended stimulus before class, and debrief afterward:

- What was the intended stimulus, in your own words?
- How did your pacing and loads compare with the intention?
- Did you meet the stimulus? How do you know?
- How would meeting the stimulus look different for a member at another level?
- How does knowing the stimulus from the inside change how you brief it?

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
- Is the intern ready to learn class structure and the back-end work, and what support do they need?$q$, true, $q$Phase 1 assessment$q$, $q$Rate patterns across the whole week, not one moment. The question is whether the intern has a solid foundation to begin learning the structure and preparation behind coaching a class.$q$, false)
  on conflict (week_n) do update set theme = excluded.theme, mentor_guide = excluded.mentor_guide, self_assessment = excluded.self_assessment, eval_title = excluded.eval_title, eval_note = excluded.eval_note, lesson_plans = excluded.lesson_plans, updated_at = now();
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
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 26, $q$Workout and stimulus$q$, $q$Completed the workout and tracked the stimulus$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (6, 27, $q$Workout and stimulus$q$, $q$Can explain what meeting the stimulus means$q$);
delete from public.eval_items where week_n = 6;
insert into public.eval_items (week_n, sort, label, detail) values (6, 1, $q$Connection$q$, $q$Builds genuine rapport and makes members feel acknowledged.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (6, 2, $q$Member understanding$q$, $q$Recognizes individual goals, motivations, and preferences.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (6, 3, $q$Communication$q$, $q$Listens, communicates clearly, and adjusts appropriately.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (6, 4, $q$Group communication$q$, $q$Delivers an organized and understandable workout briefing.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (6, 5, $q$Self-awareness$q$, $q$Can identify strengths, weaknesses, and opportunities to improve.$q$);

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
insert into public.tasks (week_n, sort, kind, title, details, body) values (7, 11, 'lesson', $q$End-of-week reflection$q$, $q$Answer on Day 3, before your end-of-week mentor discussion$q$, $q$Look back over the whole week: your warm-ups, your Cue Log, and what you saw at the front of the funnel. Use specific examples and leave out private details about members and prospective members.$q$);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What does a well-prepared class feel like to members?$q$ from public.tasks where week_n = 7 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What patterns did you notice in the cues you tracked?$q$ from public.tasks where week_n = 7 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$How does the front of the funnel connect to the member experience?$q$ from public.tasks where week_n = 7 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 4, 'short', $q$What is one thing you want to practice in Week 8?$q$ from public.tasks where week_n = 7 and title = 'End-of-week reflection' and sort = 11;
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
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 1, $q$Preparation$q$, $q$Lesson plan submitted 24 hours ahead and approved$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 2, $q$Preparation$q$, $q$Prepared the warm-up before class$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 3, $q$Preparation$q$, $q$Reviewed the plan with the mentor$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 4, $q$Preparation$q$, $q$Space, equipment, and timing checked$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 5, $q$Leading the warm-up$q$, $q$Positioned where all can see and hear$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 6, $q$Leading the warm-up$q$, $q$Demonstrated, then led$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 7, $q$Leading the warm-up$q$, $q$Short, clear instructions, one at a time$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 8, $q$Leading the warm-up$q$, $q$Scanned the room and kept members engaged$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 9, $q$Leading the warm-up$q$, $q$Kept to the approved general warm-up$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 10, $q$Presence and connection$q$, $q$Warm, steady voice and open posture$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 11, $q$Presence and connection$q$, $q$Used names and greeted members$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 12, $q$Presence and connection$q$, $q$Kept energy matched to the room$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 13, $q$Cue observation$q$, $q$Recorded exact cues, not general impressions$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 14, $q$Cue observation$q$, $q$Recorded how members responded$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 15, $q$Cue observation$q$, $q$Judged effect with evidence$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 16, $q$Cue observation$q$, $q$Explained why a cue worked or didn't$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 17, $q$Boundaries$q$, $q$No corrections or coaching of the workout$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 18, $q$Boundaries$q$, $q$No changes to the plan on the fly$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 19, $q$Boundaries$q$, $q$Signaled mentor about safety or limitations$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 20, $q$Back end$q$, $q$Engaged in front-of-funnel learning (view only)$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 21, $q$Back end$q$, $q$Respected prospective member privacy$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 22, $q$Semi-private (Day 3)$q$, $q$Reviewed the member's tablet and the whole day's plan with them$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 23, $q$Semi-private (Day 3)$q$, $q$Explained the plan as written; no changes$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 24, $q$Semi-private (Day 3)$q$, $q$Referred modifications to the mentor$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 25, $q$Workout and stimulus$q$, $q$Completed the workout and tracked the stimulus$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (7, 26, $q$Workout and stimulus$q$, $q$Can explain what meeting the stimulus means$q$);
delete from public.eval_items where week_n = 7;
insert into public.eval_items (week_n, sort, label, detail) values (7, 1, $q$Class structure$q$, $q$Describes how a class is structured and prepared.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (7, 2, $q$Leading the warm-up$q$, $q$Leads the general warm-up clearly and with presence.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (7, 3, $q$Instructions and demonstrations$q$, $q$Uses short, clear instructions and demonstrations.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (7, 4, $q$Cue observation$q$, $q$Records cues and member responses with specific evidence.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (7, 5, $q$Front of the funnel$q$, $q$Explains how a new member finds the gym and where the CRM fits.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (7, 6, $q$Boundaries$q$, $q$Stays within the approved plan and boundaries.$q$);

-- Week 8: Specific warm-ups and cue effectiveness
update public.tasks set sort = sort + 20 where week_n = 8 and sort between 6 and 19 and floor_day is null and title <> 'On the floor this week' and title not like 'Floor guide:%' and title <> 'End-of-week reflection';
delete from public.tasks where week_n = 8 and (floor_day is not null or title like 'Floor guide:%' or title = 'End-of-week reflection');
update public.tasks set details = $q$Add the specific warm-up, judge cues with evidence, and run the observe-and-debrief loop.$q$, body = $q$**Theme: leading with purpose.** A specific warm-up prepares members for the movements they are about to perform. Understanding why a cue works, or doesn't, is the first step to coaching with it.

Week 8 builds straight on Week 7. You lead the general warm-up with less help and add a specific warm-up your mentor approves, tied to the day's workout. You keep tracking the coach's cues, and this week you judge how well they worked, with evidence.

### What's new this week

- You lead the general warm-up with less help, and add a mentor-approved specific warm-up.
- Your lesson plan now covers both warm-ups, what the workout's movements demand, and how the specific warm-up connects to the workout.
- You judge cue effectiveness: what worked, what didn't, and why.
- On Day 3, in semi-private, you go through each member's tablet and their whole plan for the day with them.
- The back end moves to an observe-and-debrief loop on a call and a session, plus a records spot-check.

### Format and daily structure

- **Hours 1 to 2:** observation, member interaction, leading your approved warm-ups, and tracking the coach's cues for the rest of class.
- **Hours 3 to 4:** study, reflection, mentor discussion, and the back-end block.
- **Your workout:** you still train. Do a class of your choice and track the stimulus: pacing, loads, intensity, and intention.

### Day by day

- **Day 1, Connect the warm-up to the workout.** Go over the day's workout with your mentor, lead the general warm-up with minimal assistance, and watch your mentor lead the specific warm-up.
- **Day 2, Lead the specific warm-up with support.** Lead the general warm-up, then the specific warm-up, with your mentor alongside you.
- **Day 3, Lead both warm-ups and review cue effectiveness.** Lead both while your mentor observes, analyze three cues from your Cue Log, and go through semi-private members' plans with them.

Read the floor guide before Day 1.

### Your lesson plan, 24 hours ahead

Submit a lesson plan in the portal at least 24 hours before each class where you present. This week it covers both warm-ups: for each, the movements and their order, timing, demonstrations, the one key instruction for each, and the purpose of each movement. Add what the workout's movements demand (positions, ranges, loads, speed) and how the specific warm-up connects to the workout, the "why" you will tell members. If you are also giving the briefing, add a short briefing plan. Your mentor marks it approved, approved with changes, or revise and resubmit, and you lead only the plan they approve.

Because plans are due 24 hours ahead, the plan for tomorrow's class is due by the start of today's class. Your mentor approves all scaling options, drills, and changes.

### Your workout and the stimulus

Ask your mentor for the intended stimulus before you train, then pay attention to:

- **Pacing:** how the effort is spread across the workout.
- **Loads:** the weights or levels you used, and why.
- **Intensity:** how hard it should feel, and how hard it did feel.
- **Intention:** the training effect the workout is meant to create.

Afterward, note whether you met the stimulus and how you know, and how the warm-up prepared you. This feeds straight into building the specific warm-up and into your briefing.

### Weekly objectives

By the end of Week 8 you can:

1. Lead the general warm-up with growing confidence and less assistance.
2. Connect a specific warm-up to the day's workout movements and intended stimulus.
3. Lead a mentor-approved specific warm-up clearly.
4. Identify the cues the coach uses and describe how effective they were, citing how members responded.
5. Recognize what makes a cue effective: short, specific, timely, and understood.
6. Take part in an observe-and-debrief loop on a call and a session, and complete a records spot-check.

### Boundaries for Week 8

You lead approved warm-ups and observe cues. You are not coaching movement or the workout.

- You may lead the mentor-approved general warm-up and specific warm-up, using the instructions and demonstrations approved with your mentor ahead of time.
- Your mentor stays responsible for safety, modifications for limitations, and any movement corrections.
- If you notice a safety concern or a member with a limitation, signal your mentor.
- You may not change the warm-up on the fly, program, scale, or coach the workout.
- You keep observing cues for the rest of class, and you do not coach during the workout.
- Semi-private plan review: you go through the member's tablet plan with them as written. You do not change the plan, programming, or loads. Questions and modifications go to your mentor.
- Back end: observe and learn only. View-only access unless your mentor says otherwise, and no contact with prospective members on your own.

### How this connects to the BaseCamp curriculum

This week's back end is the observe-and-debrief loop on calls and sessions, and the system focus is the records spot-check. The week ends with your Week 8 checkpoint with your mentor and Morrill.

- **Why it matters:** the Week 12 Presenter gate includes a filmed warm-up you lead start to finish, and a systems check on member records, session notes, and call logs.
- **Filmed rep:** with your mentor's OK, film both warm-ups on Day 3. It is practice for the Presenter gate and your filmed rep for the checkpoint. Write your self-review first.
- **PushPress:** keep session notes factual and specific, with no sensitive details.
- **Every week:** the daily online lesson and homework (homework unlocks next week), the team huddle, and tracking your own six health pillars in the HSN app.
- **Reading:** The Coaching Habit by Michael Bungay Stanier.
- **Next:** Week 9 adds your first coached segments with feedback. This week's cue observations are the foundation.

### End-of-week outcome

You can lead a clear general and specific warm-up connected to the workout, evaluate cues with evidence, and take part in an observe-and-debrief loop on calls and sessions.$q$, sort = 6 where week_n = 8 and title = 'On the floor this week';
insert into public.tasks (week_n, sort, kind, title, details, body) select 8, 6, 'lesson', $q$On the floor this week$q$, $q$Add the specific warm-up, judge cues with evidence, and run the observe-and-debrief loop.$q$, $q$**Theme: leading with purpose.** A specific warm-up prepares members for the movements they are about to perform. Understanding why a cue works, or doesn't, is the first step to coaching with it.

Week 8 builds straight on Week 7. You lead the general warm-up with less help and add a specific warm-up your mentor approves, tied to the day's workout. You keep tracking the coach's cues, and this week you judge how well they worked, with evidence.

### What's new this week

- You lead the general warm-up with less help, and add a mentor-approved specific warm-up.
- Your lesson plan now covers both warm-ups, what the workout's movements demand, and how the specific warm-up connects to the workout.
- You judge cue effectiveness: what worked, what didn't, and why.
- On Day 3, in semi-private, you go through each member's tablet and their whole plan for the day with them.
- The back end moves to an observe-and-debrief loop on a call and a session, plus a records spot-check.

### Format and daily structure

- **Hours 1 to 2:** observation, member interaction, leading your approved warm-ups, and tracking the coach's cues for the rest of class.
- **Hours 3 to 4:** study, reflection, mentor discussion, and the back-end block.
- **Your workout:** you still train. Do a class of your choice and track the stimulus: pacing, loads, intensity, and intention.

### Day by day

- **Day 1, Connect the warm-up to the workout.** Go over the day's workout with your mentor, lead the general warm-up with minimal assistance, and watch your mentor lead the specific warm-up.
- **Day 2, Lead the specific warm-up with support.** Lead the general warm-up, then the specific warm-up, with your mentor alongside you.
- **Day 3, Lead both warm-ups and review cue effectiveness.** Lead both while your mentor observes, analyze three cues from your Cue Log, and go through semi-private members' plans with them.

Read the floor guide before Day 1.

### Your lesson plan, 24 hours ahead

Submit a lesson plan in the portal at least 24 hours before each class where you present. This week it covers both warm-ups: for each, the movements and their order, timing, demonstrations, the one key instruction for each, and the purpose of each movement. Add what the workout's movements demand (positions, ranges, loads, speed) and how the specific warm-up connects to the workout, the "why" you will tell members. If you are also giving the briefing, add a short briefing plan. Your mentor marks it approved, approved with changes, or revise and resubmit, and you lead only the plan they approve.

Because plans are due 24 hours ahead, the plan for tomorrow's class is due by the start of today's class. Your mentor approves all scaling options, drills, and changes.

### Your workout and the stimulus

Ask your mentor for the intended stimulus before you train, then pay attention to:

- **Pacing:** how the effort is spread across the workout.
- **Loads:** the weights or levels you used, and why.
- **Intensity:** how hard it should feel, and how hard it did feel.
- **Intention:** the training effect the workout is meant to create.

Afterward, note whether you met the stimulus and how you know, and how the warm-up prepared you. This feeds straight into building the specific warm-up and into your briefing.

### Weekly objectives

By the end of Week 8 you can:

1. Lead the general warm-up with growing confidence and less assistance.
2. Connect a specific warm-up to the day's workout movements and intended stimulus.
3. Lead a mentor-approved specific warm-up clearly.
4. Identify the cues the coach uses and describe how effective they were, citing how members responded.
5. Recognize what makes a cue effective: short, specific, timely, and understood.
6. Take part in an observe-and-debrief loop on a call and a session, and complete a records spot-check.

### Boundaries for Week 8

You lead approved warm-ups and observe cues. You are not coaching movement or the workout.

- You may lead the mentor-approved general warm-up and specific warm-up, using the instructions and demonstrations approved with your mentor ahead of time.
- Your mentor stays responsible for safety, modifications for limitations, and any movement corrections.
- If you notice a safety concern or a member with a limitation, signal your mentor.
- You may not change the warm-up on the fly, program, scale, or coach the workout.
- You keep observing cues for the rest of class, and you do not coach during the workout.
- Semi-private plan review: you go through the member's tablet plan with them as written. You do not change the plan, programming, or loads. Questions and modifications go to your mentor.
- Back end: observe and learn only. View-only access unless your mentor says otherwise, and no contact with prospective members on your own.

### How this connects to the BaseCamp curriculum

This week's back end is the observe-and-debrief loop on calls and sessions, and the system focus is the records spot-check. The week ends with your Week 8 checkpoint with your mentor and Morrill.

- **Why it matters:** the Week 12 Presenter gate includes a filmed warm-up you lead start to finish, and a systems check on member records, session notes, and call logs.
- **Filmed rep:** with your mentor's OK, film both warm-ups on Day 3. It is practice for the Presenter gate and your filmed rep for the checkpoint. Write your self-review first.
- **PushPress:** keep session notes factual and specific, with no sensitive details.
- **Every week:** the daily online lesson and homework (homework unlocks next week), the team huddle, and tracking your own six health pillars in the HSN app.
- **Reading:** The Coaching Habit by Michael Bungay Stanier.
- **Next:** Week 9 adds your first coached segments with feedback. This week's cue observations are the foundation.

### End-of-week outcome

You can lead a clear general and specific warm-up connected to the workout, evaluate cues with evidence, and take part in an observe-and-debrief loop on calls and sessions.$q$ where not exists (select 1 from public.tasks where week_n = 8 and title = 'On the floor this week');
insert into public.tasks (week_n, sort, kind, title, details, body) values (8, 7, 'lesson', $q$Floor guide: The specific warm-up and judging cues$q$, $q$Read before Day 1. Planning and leading a specific warm-up, what makes a cue effective, and the observe-and-debrief loop.$q$, $q$The general warm-up prepares the whole body. The specific warm-up prepares members for the exact movements, positions, and loads in the workout. It is built from the workout, not from habit.

- **General warm-up:** raise temperature and heart rate, move the major joints, get focused.
- **Specific warm-up:** prepare for the workout's movements, positions, and demands.

### Planning a specific warm-up with your mentor

1. Go over the workout: movements, reps, loads, and time domain.
2. Identify what members need to be ready for: positions, ranges, and speed.
3. Choose the mentor-approved drills and their order.
4. Decide how you will demonstrate each movement.
5. Plan the timing so members are ready when the workout begins.

Your mentor approves the plan before class. Don't change it on the fly.

### Leading it

- **Explain why:** tell members how each movement connects to the workout.
- **Demonstrate, then lead:** short, clear instructions, one at a time.
- **Scan the room:** if you see a safety concern or a limitation, signal your mentor.
- **Transition smoothly** from the general to the specific warm-up.

### What makes a cue effective

- **Short:** a few words.
- **Specific:** points to one thing to do.
- **Timely:** said when the member can use it.
- **Understood:** the member knows what it means.
- **Supported:** a demonstration often makes the cue clearer.

Look at your Week 7 Cue Log. Which of the effective cues had these traits?

### Judging effectiveness with evidence

- Name the cue and the member's response.
- Compare members: did the same cue work for everyone? (Week 4: people differ.)
- When a cue didn't work, describe what you saw and ask your mentor what they would try. Don't guess.

Your Cue Log keeps the same columns as Week 7: the time or segment, the exact cue, its type (verbal, demonstration, spatial, or tactile), how the member responded, the effect (clear change, some change, no change, or unclear), and why. End each day by picking one cue you'd like to discuss.

### The observe-and-debrief loop

Observe, record, debrief, adjust. You will use it on a call and a session this week.

The records spot-check asks one question: are your PushPress notes and any CRM entries accurate, complete, and factual? Notes should be specific and useful to the next person who reads them.

### Semi-private: going through the member's plan

On Day 3 you go through each semi-private member's tablet and their whole plan for the day with them, the same way as in Week 7: read the whole plan first, walk them through it in order (what is planned, the flow, the loads, and the goal), ask how they feel and about limitations, then listen. Go through it as written, send any change to your mentor, and keep the member's information private.

### Lesson plans and the stimulus

Submit your lesson plan at least 24 hours before class. Be specific about movements, order, timing, and the purpose of each part, and plan your demonstration and the one short instruction for each movement. Meeting the stimulus means doing the workout in a way that delivers its intended effect, not just finishing it. Use what you learn to connect the warm-up to the workout and to judge whether cues helped members meet the stimulus.

### Takeaway

A specific warm-up connects directly to the workout. Understanding why a cue works prepares you to coach with it in Week 9.$q$);
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 1, 'mc', $q$What should a specific warm-up be built from?$q$, $q$["The warm-up members liked best last week", "The day's workout: its movements, positions, and loads", "Whatever drills the intern knows how to demonstrate", "The same routine every day, so members learn it"]$q$::jsonb from public.tasks where week_n = 8 and title = $q$Floor guide: The specific warm-up and judging cues$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 1 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 2, 'mc', $q$The coach tells a member "Elbows up" on the front squat, and the next few reps look the same. What do you write and do?$q$, $q$["Mark it as a bad cue and move on", "Give the member a different cue yourself", "Record the cue, that nothing changed, and ask your mentor what they would try", "Repeat the cue louder the next time you see it"]$q$::jsonb from public.tasks where week_n = 8 and title = $q$Floor guide: The specific warm-up and judging cues$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 2 from ins;
with ins as (insert into public.quiz_questions (task_id, sort, kind, prompt, choices) select id, 3, 'mc', $q$What are the steps of the observe-and-debrief loop?$q$, $q$["Watch, judge, correct, move on", "Plan, present, film, review", "Notice, decide, coach, repeat", "Observe, record, debrief, adjust"]$q$::jsonb from public.tasks where week_n = 8 and title = $q$Floor guide: The specific warm-up and judging cues$q$ returning id)
  insert into public.quiz_keys (question_id, correct) select id, 3 from ins;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 4, 'short', $q$Describe one cue from your Cue Log and how members responded. Was it short, specific, timely, and understood?$q$ from public.tasks where week_n = 8 and title = $q$Floor guide: The specific warm-up and judging cues$q$;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (8, 8, 'lesson', $q$Floor day 1: Connect the warm-up to the workout$q$, $q$Lead the general warm-up and see how the specific warm-up prepares members$q$, $q$Today you learn how a specific warm-up prepares members for the workout.

- Go over the day's workout with your mentor: movements, stimulus, and what members need to be ready for.
- Lead the general warm-up with minimal assistance.
- Watch your mentor lead the specific warm-up and note how it connects to the workout.
- Track cues for the rest of class and how members respond.

### Back end (hours 3 to 4)

Observe-and-debrief a call: sit in on or listen to a recorded call with your mentor, then debrief what happened.

### Today's task

Write how the specific warm-up connected to the workout, and add to your Cue Log.

### Your workout

Ask your mentor for the intended stimulus before you train, then notice your pacing, loads, intensity, and intention.$q$, 1);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$How did the specific warm-up prepare members for what came next?$q$ from public.tasks where week_n = 8 and floor_day = 1;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$Which cues did you track, and how did members respond?$q$ from public.tasks where week_n = 8 and floor_day = 1;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$What did you learn from the call you observed?$q$ from public.tasks where week_n = 8 and floor_day = 1;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (8, 9, 'lesson', $q$Floor day 2: Lead the specific warm-up with support$q$, $q$Lead both warm-ups with your mentor alongside you; records spot-check$q$, $q$Today you lead a mentor-approved specific warm-up with your mentor alongside you.

- Prepare the specific warm-up with your mentor before class: movements, order, demonstrations, and timing.
- Lead the general warm-up, then lead the specific warm-up with your mentor's support.
- Use short, clear instructions and demonstrate each movement.
- Track cues for the rest of class and judge how effective they were.

### Back end (hours 3 to 4)

Records spot-check with your mentor: go through your PushPress session notes and any CRM entries for accuracy and completeness.

### Today's task

Deliver the specific warm-up with your mentor's support and add to your Cue Log.

### Your workout

Ask your mentor for the intended stimulus before you train, then notice your pacing, loads, intensity, and intention.$q$, 2);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$What helped you explain the purpose of each movement, and where was it harder?$q$ from public.tasks where week_n = 8 and floor_day = 2;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What did the records spot-check show about your notes?$q$ from public.tasks where week_n = 8 and floor_day = 2;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$Your workout today: what was the intended stimulus, how did your pacing, loads, and effort compare, and how did the warm-up prepare you?$q$ from public.tasks where week_n = 8 and floor_day = 2;
insert into public.tasks (week_n, sort, kind, title, details, body, floor_day) values (8, 10, 'lesson', $q$Floor day 3: Lead both warm-ups and review cue effectiveness$q$, $q$Lead both with minimal assistance, analyze three cues, and go through semi-private plans$q$, $q$Today you lead the general and specific warm-ups with minimal assistance, then analyze the cues you tracked.

- Prepare both warm-ups on your own and go over them with your mentor before class.
- Lead the general and specific warm-ups while your mentor observes.
- With your mentor's OK, film your warm-ups. It is practice for the Presenter gate and your filmed rep for the checkpoint.
- Go back through your Cue Log from Weeks 7 and 8 and pick three cues to analyze: what worked, what didn't, and why.
- **Semi-private:** go through each member's tablet and walk them through their whole plan for the day, as written. Send any change or modification question to your mentor.

### Back end (hours 3 to 4)

Observe-and-debrief a session: go through a session with your mentor and the notes written about it, and sum up what you learned.

### Today's task

Deliver both warm-ups while your mentor observes, analyze three cues, and go through members' plans in semi-private.

### Your workout

Ask your mentor for the intended stimulus before you train, then notice your pacing, loads, intensity, and intention.$q$, 3);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$Which cue was most effective, and which was least effective? What made the difference, and what might have helped?$q$ from public.tasks where week_n = 8 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What did you learn from the session you observed?$q$ from public.tasks where week_n = 8 and floor_day = 3;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$In your semi-private plan reviews, what did members ask, and what helped you explain the plan clearly?$q$ from public.tasks where week_n = 8 and floor_day = 3;
insert into public.tasks (week_n, sort, kind, title, details, body) values (8, 11, 'lesson', $q$End-of-week reflection$q$, $q$Answer on Day 3, before your end-of-week mentor discussion and the checkpoint$q$, $q$Look back over the week: both warm-ups, your Cue Log, the observe-and-debrief loop, and your records. Use specific examples from your Cue Log and leave out private details about members and prospective members.$q$);
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 1, 'short', $q$How has your ability to explain the why of a warm-up changed?$q$ from public.tasks where week_n = 8 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 2, 'short', $q$What makes a cue effective? Give evidence from your Cue Log.$q$ from public.tasks where week_n = 8 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 3, 'short', $q$What is one habit in your records you want to improve?$q$ from public.tasks where week_n = 8 and title = 'End-of-week reflection' and sort = 11;
insert into public.quiz_questions (task_id, sort, kind, prompt) select id, 4, 'short', $q$What is one thing you want to practice in Week 9?$q$ from public.tasks where week_n = 8 and title = 'End-of-week reflection' and sort = 11;
insert into public.floor_weeks (week_n, theme, mentor_guide, self_assessment, eval_title, eval_note, lesson_plans) values (8, $q$Specific warm-ups and cue effectiveness$q$, $q$### Your role this week

The intern leads the general warm-up with less help and adds a specific warm-up you approve, tied to the workout. They keep tracking cues. Help them connect the warm-up to the workout and judge cues with evidence, not opinion. The intern's floor plan has the day-by-day detail; this guide covers your side.

### Before the week begins

- Share the week's workouts early so the intern can plan the specific warm-ups.
- Approve every movement, demonstration, and instruction the intern will use.
- Tell the other coaches that the intern will lead the warm-up and may ask about cues.
- Arrange a call and a session for observe-and-debrief, and set time for the records spot-check on Day 2.
- Agree how you will return lesson-plan feedback within 24 hours of each submission. Plans arrive in the Lesson plans section on this page.
- Tell the intern which class workout they will do and share its intended stimulus.
- Plan to film Day 3 if you agree. It is their filmed rep for the checkpoint.

### Day by day

**Day 1, Connect the warm-up to the workout.** Go over the workout together, let them lead the general warm-up with minimal help, and lead the specific warm-up yourself so they can see how it connects. Back end: observe-and-debrief a call. You're evaluating: do they see how the specific warm-up connects to the workout? Ask: "How did the specific warm-up prepare members for what came next?"

**Day 2, Lead the specific warm-up with support.** Prepare it with them before class, then stay alongside while they lead both warm-ups. Back end: the records spot-check on their PushPress notes and any CRM entries. You're evaluating: is the specific warm-up accurate, clear, and tied to the workout? Ask: "What helped you explain the purpose of each movement?"

**Day 3, Lead both warm-ups and review cue effectiveness.** They prepare on their own and go over it with you, then lead both while you observe. They analyze three cues from Weeks 7 and 8 and do the semi-private plan reviews. Back end: observe-and-debrief a session and the notes written about it. You're evaluating: can they lead both warm-ups and explain what makes a cue effective, with evidence? Ask: "Which cue was least effective, and what might have helped?"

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

On Day 3 the intern goes through each semi-private member's tablet and whole plan for the day with them. Tell them which members they will review with and anything they should know first. Sit in on the first review, let the intern lead, and step in only for safety or plan changes. Look for the whole plan covered in order, listening, limitations asked about, and no changes to the plan. Debrief by asking what the member asked, and what helped them explain the plan clearly.

### Lesson plan evaluation (due 24 hours ahead)

Evaluate each plan in time for the intern to revise, and approve it before they present. This week the purpose of each movement should be stated and tied to the workout, for both warm-ups. Decide: approved, approved with changes, or revise and resubmit. Name what is strong and one thing to change. Ask before telling.

### Stimulus debrief

Share the intended stimulus before class, then debrief afterward:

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

The intern may lead the approved general and specific warm-ups using the instructions and demonstrations you approved. You stay responsible for safety, modifications for limitations, and any movement corrections. They may not change the warm-up on the fly, program, scale, or coach the workout, and on the back end they observe only, with no contact with prospective members on their own.

### Ready for Week 9 if

The intern can lead clear general and specific warm-ups with minimal help, analyze cues with evidence, and keep accurate records. This prepares them for first coached segments in Week 9. It is not clearance to coach independently.

### Your end-of-week evaluation

Rate the six items below for the whole week. Use the strengths, development, and next-focus boxes for your mentor reflection: what the intern is doing well when leading, which cues they read accurately and which they missed, and what they should practice in Week 9. The Week 8 checkpoint with Morrill uses the same week, so record this before the checkpoint.$q$, false, $q$Ready for Week 9?$q$, $q$Rate the whole week. Ready for Week 9 means clear general and specific warm-ups with minimal help, cues analyzed with evidence, and accurate records. It prepares the intern for first coached segments; it is not clearance to coach independently.$q$, true)
  on conflict (week_n) do update set theme = excluded.theme, mentor_guide = excluded.mentor_guide, self_assessment = excluded.self_assessment, eval_title = excluded.eval_title, eval_note = excluded.eval_note, lesson_plans = excluded.lesson_plans, updated_at = now();
delete from public.floor_checklist_items where week_n = 8;
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 1, $q$Preparation$q$, $q$Lesson plan submitted 24 hours ahead and approved$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 2, $q$Preparation$q$, $q$Prepared the warm-up before class$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 3, $q$Preparation$q$, $q$Reviewed the plan with the mentor$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 4, $q$Preparation$q$, $q$Space, equipment, and timing checked$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 5, $q$Leading the warm-up$q$, $q$Positioned where all can see and hear$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 6, $q$Leading the warm-up$q$, $q$Demonstrated, then led$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 7, $q$Leading the warm-up$q$, $q$Short, clear instructions, one at a time$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 8, $q$Leading the warm-up$q$, $q$Scanned the room and kept members engaged$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 9, $q$Leading the warm-up$q$, $q$Connected the specific warm-up to the workout$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 10, $q$Presence and connection$q$, $q$Warm, steady voice and open posture$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 11, $q$Presence and connection$q$, $q$Used names and greeted members$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 12, $q$Presence and connection$q$, $q$Kept energy matched to the room$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 13, $q$Cue observation$q$, $q$Recorded exact cues, not general impressions$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 14, $q$Cue observation$q$, $q$Recorded how members responded$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 15, $q$Cue observation$q$, $q$Judged effect with evidence$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 16, $q$Cue observation$q$, $q$Explained why a cue worked or didn't$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 17, $q$Boundaries$q$, $q$No corrections or coaching of the workout$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 18, $q$Boundaries$q$, $q$No changes to the plan on the fly$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 19, $q$Boundaries$q$, $q$Signaled mentor about safety or limitations$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 20, $q$Back end$q$, $q$Took part in the call or session debrief$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 21, $q$Back end$q$, $q$Notes accurate and complete (spot-check)$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 22, $q$Semi-private (Day 3)$q$, $q$Reviewed the member's tablet and the whole day's plan with them$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 23, $q$Semi-private (Day 3)$q$, $q$Explained the plan as written; no changes$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 24, $q$Semi-private (Day 3)$q$, $q$Referred modifications to the mentor$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 25, $q$Workout and stimulus$q$, $q$Completed the workout and tracked the stimulus$q$);
insert into public.floor_checklist_items (week_n, sort, section, label) values (8, 26, $q$Workout and stimulus$q$, $q$Can explain what meeting the stimulus means$q$);
delete from public.eval_items where week_n = 8;
insert into public.eval_items (week_n, sort, label, detail) values (8, 1, $q$General warm-up$q$, $q$Leads the general warm-up with minimal assistance.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (8, 2, $q$Warm-up to workout$q$, $q$Connects the specific warm-up to the workout.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (8, 3, $q$Specific warm-up$q$, $q$Leads the specific warm-up clearly and accurately.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (8, 4, $q$Cue analysis$q$, $q$Analyzes cues and explains why they were effective or not.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (8, 5, $q$Debrief loop and records$q$, $q$Completes the observe-and-debrief loop and the records spot-check.$q$);
insert into public.eval_items (week_n, sort, label, detail) values (8, 6, $q$Boundaries$q$, $q$Stays within the approved plan and boundaries.$q$);
update public.weeks set summary = $q$Week 8 is the halfway point of the Presenter phase and the first formal checkpoint. Your mentor and Morrill will review your film, your records, and how you handle feedback. On the floor, you add a specific warm-up tied to the workout, judge the coach's cues with evidence, and run an observe-and-debrief loop on a call and a session. Coached segments start in Week 9. The lessons this week are about the things the checkpoint looks at most closely.$q$, system_focus = $q$The first records spot-check: your session notes and any CRM entries, reviewed like film.$q$, updated_at = now() where n = 8;
update public.tasks set details = $q$With your mentor's OK, film both warm-ups on Day 3. It is your filmed rep for the checkpoint. Write your self-review first.$q$ where week_n = 8 and kind = 'film' and title = 'Filmed rep';

do $$
begin
  if (select count(*) from public.floor_weeks where week_n between 5 and 8) <> 4
     or not (select bool_and(lesson_plans) from public.floor_weeks where week_n in (7, 8))
     or (select count(*) from public.tasks where floor_day is not null and week_n between 5 and 8) <> 12
     or (select count(*) from public.tasks where week_n between 5 and 8 and title like 'Floor guide:%') <> 4
     or (select count(*) from public.floor_checklist_items where week_n between 5 and 8 and section = 'Workout and stimulus') <> 8
     or not exists (select 1 from public.floor_weeks where week_n = 6 and self_assessment) then
    raise exception 'weeks 5 to 8 floor content load incomplete';
  end if;
end $$;
commit;
