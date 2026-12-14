import type { FloorWeek } from '@/lib/floor';
import { classLabel, hoursAhead, isoToChicagoInput, PLAN_CHECKS, SPECIFIC_FROM_WEEK, SPECIFIC_ROWS, STATUS, WARMUP_ROWS, type LessonPlan, type WarmupRow } from '@/lib/lessonplans';

type Action = (formData: FormData) => Promise<void>;

function badge(p: LessonPlan) {
  const cls = p.status === 'approved' || p.status === 'changes' ? '' : p.status === 'revise' ? ' grey' : ' blue';
  return <span className={`badge${cls}`}>{STATUS[p.status]}</span>;
}

function ahead(p: LessonPlan) {
  const h = hoursAhead(p);
  const label = h >= 48 ? `${Math.floor(h / 24)} days` : `${Math.max(0, Math.floor(h))} hours`;
  return h >= 24 ? (
    <span className="sub">Submitted {label} before class.</span>
  ) : (
    <span className="warn" style={{ display: 'block' }}>Submitted {label} before class, less than the 24 hours the plan needs.</span>
  );
}

// The plan as written, for whoever is reading it.
function PlanView({ p }: { p: LessonPlan }) {
  const plan = p.plan ?? {};
  const line = (label: string, v?: string) =>
    v ? (
      <p className="quiz-answer" style={{ whiteSpace: 'pre-wrap' }}>
        <strong>{label}:</strong> {v}
      </p>
    ) : null;
  return (
    <div className="stack" style={{ gap: 8, marginTop: 10 }}>
      {line('Workout and intended stimulus', plan.workout)}
      {line('What the movements demand', plan.demands)}
      <RowsView title="General warm-up" rows={plan.warmup} />
      <RowsView title="Specific warm-up" rows={plan.specific} />
      {line('How the specific warm-up connects to the workout', plan.connection)}
      {line('Safety and limitations', plan.safety)}
      {line('Semi-private plan review', plan.semi_private)}
      {line('Timing and transitions', plan.timing)}
      {line('Briefing plan', plan.briefing)}
    </div>
  );
}

function RowsView({ title, rows }: { title: string; rows?: WarmupRow[] }) {
  if (!rows?.length) return null;
  return (
    <div>
      <div className="sub" style={{ fontWeight: 600 }}>{title}</div>
      <ol style={{ margin: '4px 0 0', paddingLeft: 20, display: 'flex', flexDirection: 'column', gap: 6, fontSize: 15 }}>
        {rows.map((r, i) => (
          <li key={i}>
            <strong>{r.movement || 'Movement'}</strong>
            {r.time ? ` · ${r.time}` : ''}
            {r.demo ? <div className="sub">Demo and key instruction: {r.demo}</div> : null}
            {r.purpose ? <div className="sub">Purpose: {r.purpose}</div> : null}
          </li>
        ))}
      </ol>
    </div>
  );
}

function RowsField({ legend, hint, prefix, n, rows, requiredFirst }: { legend: string; hint: string; prefix: string; n: number; rows?: WarmupRow[]; requiredFirst: boolean }) {
  return (
    <fieldset className="check-group">
      <legend>{legend}</legend>
      <span className="sub">{hint}</span>
      {Array.from({ length: n }, (_, i) => {
        const r = rows?.[i];
        const k = i + 1;
        return (
          <div key={i} className="lp-row">
            <span className="lp-n">{k}</span>
            <input name={`${prefix}m${k}`} className="input" placeholder="Movement or drill" aria-label={`${legend}: movement ${k}`} defaultValue={r?.movement ?? ''} required={requiredFirst && i === 0} />
            <input name={`${prefix}t${k}`} className="input" placeholder="Time or reps" aria-label={`${legend}: time or reps ${k}`} defaultValue={r?.time ?? ''} />
            <input name={`${prefix}d${k}`} className="input" placeholder="Demo and key instruction" aria-label={`${legend}: demonstration and key instruction ${k}`} defaultValue={r?.demo ?? ''} />
            <input name={`${prefix}p${k}`} className="input" placeholder="Purpose" aria-label={`${legend}: purpose ${k}`} defaultValue={r?.purpose ?? ''} />
          </div>
        );
      })}
    </fieldset>
  );
}

function Feedback({ p, floor }: { p: LessonPlan; floor: FloorWeek }) {
  if (!p.reviewed_at) return null;
  return (
    <div className="stack" style={{ gap: 6, marginTop: 10 }}>
      {p.strong ? <p className="quiz-answer"><strong>What is strong:</strong> {p.strong}</p> : null}
      {p.change ? <p className="quiz-answer"><strong>What to change:</strong> {p.change}</p> : null}
      <span className="sub">
        {(p.reviewer && floor.reviewers.get(p.reviewer)) || 'Your mentor'} · {new Date(p.reviewed_at).toLocaleDateString('en-US', { month: 'short', day: 'numeric' })}
      </span>
    </div>
  );
}

function PlanForm({ p, week, action, submitLabel }: { p?: LessonPlan; week: number; action: Action; submitLabel: string }) {
  const plan = p?.plan ?? {};
  const key = p?.id ?? 'new';
  const specific = week >= SPECIFIC_FROM_WEEK;
  return (
    <form action={action} className="stack" style={{ gap: 14, marginTop: 12 }}>
      <input type="hidden" name="weekN" value={week} />
      {p ? <input type="hidden" name="planId" value={p.id} /> : null}
      <div className="field">
        <label htmlFor={`c-${key}`}>Class date and time (Houston time)</label>
        <input id={`c-${key}`} name="class_at" type="datetime-local" className="input" required defaultValue={p ? isoToChicagoInput(p.class_at) : ''} />
      </div>
      <div className="field">
        <label htmlFor={`w-${key}`}>Workout: name, movements, and intended stimulus</label>
        <textarea id={`w-${key}`} name="workout" className="textarea" required defaultValue={plan.workout ?? ''} style={{ minHeight: 64 }} />
      </div>
      {specific ? (
        <div className="field">
          <label htmlFor={`dm-${key}`}>What do the workout&apos;s movements demand? Positions, ranges, loads, speed</label>
          <textarea id={`dm-${key}`} name="demands" className="textarea" required defaultValue={plan.demands ?? ''} style={{ minHeight: 56 }} />
        </div>
      ) : null}
      <RowsField
        legend="General warm-up, in order"
        hint="For each movement: time or reps, your demonstration and the one key instruction you will give, and its purpose."
        prefix="w"
        n={WARMUP_ROWS}
        rows={plan.warmup}
        requiredFirst
      />
      {specific ? (
        <>
          <RowsField
            legend="Specific warm-up, tied to the workout"
            hint="Same columns. The purpose of each movement should say how it prepares members for the workout."
            prefix="s"
            n={SPECIFIC_ROWS}
            rows={plan.specific}
            requiredFirst
          />
          <div className="field">
            <label htmlFor={`cn-${key}`}>How the specific warm-up connects to the workout, and the why you will tell members</label>
            <textarea id={`cn-${key}`} name="connection" className="textarea" required defaultValue={plan.connection ?? ''} style={{ minHeight: 56 }} />
          </div>
        </>
      ) : null}
      <div className="field">
        <label htmlFor={`s-${key}`}>Safety and limitations: what you will do if you see a concern or a member with a limitation</label>
        <textarea id={`s-${key}`} name="safety" className="textarea" required defaultValue={plan.safety ?? ''} style={{ minHeight: 56 }} />
      </div>
      <div className="field">
        <label htmlFor={`p-${key}`}>Semi-private plan review (Day 3): what you will cover with each member</label>
        <textarea id={`p-${key}`} name="semi_private" className="textarea" defaultValue={plan.semi_private ?? ''} style={{ minHeight: 56 }} />
      </div>
      <div className="field">
        <label htmlFor={`t-${key}`}>Timing: total time and transitions</label>
        <textarea id={`t-${key}`} name="timing" className="textarea" defaultValue={plan.timing ?? ''} style={{ minHeight: 48 }} />
      </div>
      <div className="field">
        <label htmlFor={`b-${key}`}>Briefing plan, if you&apos;re giving it: overview, stimulus, goals, scaling, questions, one line each</label>
        <textarea id={`b-${key}`} name="briefing" className="textarea" defaultValue={plan.briefing ?? ''} style={{ minHeight: 56 }} />
      </div>
      <div>
        <button className="btn blue" type="submit">{submitLabel}</button>
      </div>
    </form>
  );
}

// The intern's side: submit, see the decision, revise and resubmit.
export function InternLessonPlans({ week, floor, editable, save, withdraw }: { week: number; floor: FloorWeek; editable: boolean; save: Action; withdraw: Action }) {
  if (!floor.lessonPlans) return null;
  return (
    <div className="card" style={{ gap: 10 }}>
      <h3 style={{ fontSize: 18 }}>Lesson plans</h3>
      <p className="sub">
        Submit a plan at least 24 hours before each class you lead, so the plan for tomorrow is in by the start of today&apos;s class. Your mentor approves it or
        asks for changes. Lead only an approved plan.
      </p>
      {floor.plans.map((p) => {
        const canEdit = editable && (p.status === 'submitted' || p.status === 'revise');
        return (
          <details key={p.id} className="floor-day" open={p.status === 'revise' && editable}>
            <summary>
              <span className="t">{classLabel(p.class_at)}</span>
              {badge(p)}
            </summary>
            <Feedback p={p} floor={floor} />
            {canEdit ? (
              <>
                <PlanForm p={p} week={week} action={save} submitLabel={p.status === 'revise' ? 'Resubmit' : 'Update plan'} />
                {!p.reviewed_at ? (
                  <form action={withdraw} style={{ marginTop: 8 }}>
                    <input type="hidden" name="planId" value={p.id} />
                    <button className="btn" type="submit">Withdraw this plan</button>
                  </form>
                ) : null}
              </>
            ) : (
              <PlanView p={p} />
            )}
          </details>
        );
      })}
      {editable ? (
        <details className="floor-day" open={!floor.plans.length}>
          <summary>
            <span className="t">New lesson plan</span>
          </summary>
          <PlanForm week={week} action={save} submitLabel="Submit to my mentor" />
        </details>
      ) : !floor.plans.length ? (
        <p className="sub">No lesson plans were submitted this week.</p>
      ) : null}
    </div>
  );
}

// The mentor's side: read each plan and decide.
export function MentorLessonPlans({ internId, week, floor, editable, review }: { internId: string; week: number; floor: FloorWeek; editable: boolean; review: Action }) {
  if (!floor.lessonPlans) return null;
  return (
    <div className="card" style={{ gap: 10 }}>
      <div className="eyebrow">For the mentor</div>
      <h3 style={{ fontSize: 18 }}>Lesson plans</h3>
      <p className="sub">Plans come in at least 24 hours before class. Return feedback in time for the intern to revise, and approve before they present.</p>
      {!floor.plans.length ? <p className="sub">No lesson plans submitted yet.</p> : null}
      {floor.plans.map((p) => {
        const checked = new Set(p.checks);
        return (
          <details key={p.id} className="floor-day" open={editable && p.status === 'submitted'}>
            <summary>
              <span className="t">{classLabel(p.class_at)}</span>
              {badge(p)}
            </summary>
            {ahead(p)}
            <PlanView p={p} />
            {editable ? (
              <form action={review} className="stack" style={{ gap: 14, marginTop: 12 }}>
                <input type="hidden" name="internId" value={internId} />
                <input type="hidden" name="weekN" value={week} />
                <input type="hidden" name="planId" value={p.id} />
                <fieldset className="check-group">
                  <legend>Evaluation</legend>
                  {PLAN_CHECKS.map(([k, label]) => (
                    <label key={k} className="check">
                      <input type="checkbox" name="checks" value={k} defaultChecked={checked.has(k)} />
                      <span>{label}</span>
                    </label>
                  ))}
                </fieldset>
                <fieldset className="check-group">
                  <legend>Decision</legend>
                  <div className="seg">
                    {(['approved', 'changes', 'revise'] as const).map((s) => (
                      <label key={s}>
                        <input type="radio" name="status" value={s} required defaultChecked={p.reviewed_at ? p.status === s : false} />
                        <span>{s === 'approved' ? 'Approved' : s === 'changes' ? 'Approved with changes' : 'Revise and resubmit'}</span>
                      </label>
                    ))}
                  </div>
                </fieldset>
                <div className="field">
                  <label htmlFor={`st-${p.id}`}>What is strong</label>
                  <textarea id={`st-${p.id}`} name="strong" className="textarea" defaultValue={p.strong} style={{ minHeight: 56 }} />
                </div>
                <div className="field">
                  <label htmlFor={`ch-${p.id}`}>What to change</label>
                  <textarea id={`ch-${p.id}`} name="change" className="textarea" defaultValue={p.change} style={{ minHeight: 56 }} />
                </div>
                <div>
                  <button className="btn blue" type="submit">{p.reviewed_at ? 'Update decision' : 'Send decision'}</button>
                </div>
              </form>
            ) : (
              <Feedback p={p} floor={floor} />
            )}
          </details>
        );
      })}
    </div>
  );
}
