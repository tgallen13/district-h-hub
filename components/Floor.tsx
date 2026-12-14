import Lesson from './Lesson';
import { bySection, LEVEL, RATING, type Evaluation, type FloorWeek } from '@/lib/floor';

type Action = (formData: FormData) => Promise<void>;
const DAYS = [1, 2, 3] as const;

function when(s: string) {
  return new Date(s).toLocaleDateString('en-US', { month: 'short', day: 'numeric' });
}

// Mentor guide for the week (staff only).
export function MentorGuide({ floor, week }: { floor: FloorWeek; week: number }) {
  if (!floor.mentorGuide) return null;
  return (
    <div className="card" style={{ gap: 8 }}>
      <div className="eyebrow">For the mentor · Week {week}</div>
      <h3 style={{ fontSize: 18 }}>Mentor guide{floor.theme ? `: ${floor.theme}` : ''}</h3>
      <details className="reader">
        <summary>Read the mentor guide</summary>
        <Lesson text={floor.mentorGuide} />
      </details>
    </div>
  );
}

// The mentor's review after each floor day: checklist, 1-3 rating, notes.
export function FloorReviewForms({
  internId,
  week,
  floor,
  dayTitles,
  editable,
  action,
}: {
  internId: string;
  week: number;
  floor: FloorWeek;
  dayTitles: Map<number, string>;
  editable: boolean;
  action: Action;
}) {
  // A week can be on the floor track for lesson plans alone, before its floor days exist.
  if (!dayTitles.size && !floor.reviews.size) return null;
  const sections = bySection(floor.checklist);
  return (
    <div className="card" style={{ gap: 10 }}>
      <div className="eyebrow">For the mentor</div>
      <h3 style={{ fontSize: 18 }}>Floor days</h3>
      <p className="sub">
        Fill this in after each floor day. The intern sees your rating and notes straight away, so keep them specific: one thing done well, one thing to
        work on.
      </p>
      {DAYS.map((d) => {
        const r = floor.reviews.get(d);
        const checked = new Set(r?.checked ?? []);
        return (
          <details key={d} className="floor-day" open={editable && !r && d === firstOpenDay(floor)}>
            <summary>
              <span className="t">{dayTitles.get(d) ?? `Floor day ${d}`}</span>
              {r ? (
                <span className="badge">
                  {r.rating ? RATING[r.rating] : 'Reviewed'} · {when(r.updated_at)}
                </span>
              ) : (
                <span className="badge grey">Not reviewed</span>
              )}
            </summary>
            {editable ? (
              <form action={action} className="stack" style={{ gap: 14, marginTop: 12 }}>
                <input type="hidden" name="internId" value={internId} />
                <input type="hidden" name="weekN" value={week} />
                <input type="hidden" name="day" value={d} />
                {sections.map(([section, items]) => (
                  <fieldset key={section} className="check-group">
                    <legend>{section || 'Checklist'}</legend>
                    {items.map((it) => (
                      <label key={it.id} className="check">
                        <input type="checkbox" name="checked" value={it.id} defaultChecked={checked.has(it.id)} />
                        <span>{it.label}</span>
                      </label>
                    ))}
                  </fieldset>
                ))}
                <fieldset className="check-group">
                  <legend>Overall</legend>
                  <div className="seg">
                    {[1, 2, 3].map((n) => (
                      <label key={n}>
                        <input type="radio" name="rating" value={n} defaultChecked={r?.rating === n} />
                        <span>
                          {n} {RATING[n]}
                        </span>
                      </label>
                    ))}
                  </div>
                </fieldset>
                <div className="field">
                  <label htmlFor={`w-${d}`}>One thing done well</label>
                  <textarea id={`w-${d}`} name="done_well" className="textarea" defaultValue={r?.done_well ?? ''} style={{ minHeight: 64 }} />
                </div>
                <div className="field">
                  <label htmlFor={`n-${d}`}>One thing to work on next</label>
                  <textarea id={`n-${d}`} name="work_on" className="textarea" defaultValue={r?.work_on ?? ''} style={{ minHeight: 64 }} />
                </div>
                <div className="field">
                  <label htmlFor={`x-${d}`}>Notes (optional)</label>
                  <textarea id={`x-${d}`} name="notes" className="textarea" defaultValue={r?.notes ?? ''} style={{ minHeight: 64 }} />
                </div>
                <div>
                  <button className="btn blue" type="submit">
                    {r ? 'Update review' : 'Save review'}
                  </button>
                </div>
              </form>
            ) : r ? (
              <ReviewBody floor={floor} day={d} />
            ) : (
              <p className="sub" style={{ marginTop: 8 }}>No review was recorded for this day.</p>
            )}
          </details>
        );
      })}
    </div>
  );
}

function firstOpenDay(floor: FloorWeek) {
  return DAYS.find((d) => !floor.reviews.has(d)) ?? 0;
}

function ReviewBody({ floor, day }: { floor: FloorWeek; day: number }) {
  const r = floor.reviews.get(day);
  if (!r) return null;
  const checked = new Set(r.checked);
  const sections = bySection(floor.checklist);
  return (
    <div className="stack" style={{ gap: 8, marginTop: 10 }}>
      {r.done_well ? (
        <p className="quiz-answer">
          <strong>Done well:</strong> {r.done_well}
        </p>
      ) : null}
      {r.work_on ? (
        <p className="quiz-answer">
          <strong>Work on next:</strong> {r.work_on}
        </p>
      ) : null}
      {r.notes ? (
        <p className="quiz-answer">
          <strong>Notes:</strong> {r.notes}
        </p>
      ) : null}
      {sections.length ? (
        <details className="reader">
          <summary>
            Checklist: {r.checked.length} of {floor.checklist.length}
          </summary>
          <div className="stack" style={{ gap: 8, marginTop: 8 }}>
            {sections.map(([section, items]) => (
              <div key={section}>
                <div className="sub" style={{ fontWeight: 600 }}>{section}</div>
                <ul className="ticks">
                  {items.map((it) => (
                    <li key={it.id} className={checked.has(it.id) ? 'on' : ''}>
                      {it.label}
                    </li>
                  ))}
                </ul>
              </div>
            ))}
          </div>
        </details>
      ) : null}
      <span className="sub">
        {floor.reviewers.get(r.reviewer) ?? 'Your mentor'} · {when(r.updated_at)}
      </span>
    </div>
  );
}

// What the intern sees: the mentor's review of each floor day so far.
export function FloorFeedback({ floor, dayTitles }: { floor: FloorWeek; dayTitles: Map<number, string> }) {
  if (!floor.reviews.size) return null;
  return (
    <div className="card" style={{ gap: 10 }}>
      <h3 style={{ fontSize: 18 }}>From your mentor</h3>
      {DAYS.filter((d) => floor.reviews.has(d)).map((d) => {
        const r = floor.reviews.get(d)!;
        return (
          <div key={d} className="item" style={{ alignItems: 'flex-start' }}>
            <div className="grow">
              <span className="t">{dayTitles.get(d) ?? `Floor day ${d}`}</span>
              <ReviewBody floor={floor} day={d} />
            </div>
            {r.rating ? <span className={`badge${r.rating === 1 ? ' grey' : ''}`}>{RATING[r.rating]}</span> : null}
          </div>
        );
      })}
    </div>
  );
}

// End-of-week evaluation. kind 'mentor': the mentor rates the intern (and sees
// the intern's self-assessment beside it). kind 'self': the intern rates
// themselves in a self-assessment week.
export function EvaluationForm({
  internId,
  week,
  floor,
  kind,
  action,
}: {
  internId: string;
  week: number;
  floor: FloorWeek;
  kind: 'mentor' | 'self';
  action: Action;
}) {
  const mine = kind === 'mentor' ? floor.mentorEval : floor.selfEval;
  const other = kind === 'mentor' ? floor.selfEval : null;
  return (
    <form action={action} className="card" style={{ gap: 14 }}>
      <div className="eyebrow">{kind === 'mentor' ? 'For the mentor' : 'Your self-assessment'}</div>
      <h3 style={{ fontSize: 18 }}>{kind === 'self' ? `${floor.evalTitle}: rate yourself` : floor.evalTitle}</h3>
      {floor.evalNote ? <p className="sub">{floor.evalNote}</p> : null}
      {kind === 'self' ? (
        <p className="sub">Rate yourself before your mentor shares their ratings. Where the two differ is where the best conversation is.</p>
      ) : other ? (
        <p className="sub">The intern&apos;s own rating is shown under each item.</p>
      ) : floor.selfAssessment ? (
        <p className="warn">The intern hasn&apos;t done their self-assessment yet. Ask them to do it first.</p>
      ) : (
        <p className="sub">Required before you can sign off this week. The intern sees it once the week is signed off.</p>
      )}
      <input type="hidden" name="internId" value={internId} />
      <input type="hidden" name="weekN" value={week} />
      {floor.evalItems.map((it) => (
        <fieldset key={it.id} className="check-group">
          <legend>{it.label}</legend>
          {it.detail ? <span className="sub">{it.detail}</span> : null}
          <div className="seg">
            {[1, 2, 3].map((n) => (
              <label key={n}>
                <input type="radio" name={`r:${it.id}`} value={n} required defaultChecked={mine?.ratings?.[it.id] === n} />
                <span>{LEVEL[n]}</span>
              </label>
            ))}
          </div>
          {other?.ratings?.[it.id] ? <span className="sub">Intern&apos;s rating: {LEVEL[other.ratings[it.id]]}</span> : null}
        </fieldset>
      ))}
      <div className="field">
        <label htmlFor={`s-${kind}`}>{kind === 'self' ? 'A strength, with a specific example' : 'Strengths observed'}</label>
        <textarea id={`s-${kind}`} name="strengths" className="textarea" required defaultValue={mine?.strengths ?? ''} />
        {other?.strengths ? <span className="sub">Intern: {other.strengths}</span> : null}
      </div>
      <div className="field">
        <label htmlFor={`d-${kind}`}>{kind === 'self' ? 'A growth area, and what you will try next' : 'Areas to develop'}</label>
        <textarea id={`d-${kind}`} name="develop" className="textarea" required defaultValue={mine?.develop ?? ''} />
        {other?.develop ? <span className="sub">Intern: {other.develop}</span> : null}
      </div>
      <div className="field">
        <label htmlFor={`f-${kind}`}>{kind === 'self' ? `Your goals for Week ${week + 1}` : `Focus for Week ${week + 1}`}</label>
        <textarea id={`f-${kind}`} name="next_focus" className="textarea" defaultValue={mine?.next_focus ?? ''} />
        {other?.next_focus ? <span className="sub">Intern: {other.next_focus}</span> : null}
      </div>
      <div>
        <button className="btn blue" type="submit">
          {mine ? 'Update' : 'Save'}
        </button>
        {mine ? <span className="sub" style={{ marginLeft: 10 }}>Saved {when(mine.updated_at)}</span> : null}
      </div>
    </form>
  );
}

// Read-only evaluation (the intern after sign-off, or anyone on a past week).
export function EvaluationView({ floor, ev, title }: { floor: FloorWeek; ev: Evaluation; title: string }) {
  return (
    <div className="card" style={{ gap: 10 }}>
      <h3 style={{ fontSize: 18 }}>{title}</h3>
      {floor.evalItems.map((it) => (
        <div key={it.id} className="item">
          <div className="grow">
            <span className="t">{it.label}</span>
            {it.detail ? <span className="sub">{it.detail}</span> : null}
          </div>
          {ev.ratings?.[it.id] ? <span className={`badge${ev.ratings[it.id] === 1 ? ' grey' : ev.ratings[it.id] === 2 ? ' blue' : ''}`}>{LEVEL[ev.ratings[it.id]]}</span> : null}
        </div>
      ))}
      {ev.strengths ? <p className="quiz-answer"><strong>Strengths:</strong> {ev.strengths}</p> : null}
      {ev.develop ? <p className="quiz-answer"><strong>To develop:</strong> {ev.develop}</p> : null}
      {ev.next_focus ? <p className="quiz-answer"><strong>Next week&apos;s focus:</strong> {ev.next_focus}</p> : null}
      <span className="sub">{floor.reviewers.get(ev.author) ?? ''} · {when(ev.updated_at)}</span>
    </div>
  );
}
