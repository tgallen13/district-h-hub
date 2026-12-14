// Lesson plans (Week 7 on): the intern plans each class they present at least
// 24 hours ahead and the mentor approves it. Shared by the intern page, the
// coach page and their server actions. Row-level security and a trigger in
// the database decide who may write what.

export type WarmupRow = { movement: string; time: string; demo: string; purpose: string };
export type Plan = {
  workout: string;
  warmup: WarmupRow[];
  // Week 8 on: the specific warm-up and how it ties to the workout.
  demands: string;
  specific: WarmupRow[];
  connection: string;
  safety: string;
  semi_private: string;
  timing: string;
  briefing: string;
};
export type LessonPlan = {
  id: string;
  class_at: string;
  plan: Partial<Plan>;
  status: 'submitted' | 'approved' | 'changes' | 'revise';
  submitted_at: string;
  reviewer: string | null;
  checks: string[];
  strong: string;
  change: string;
  reviewed_at: string | null;
};

export const WARMUP_ROWS = 7;
export const SPECIFIC_ROWS = 6;
export const SPECIFIC_FROM_WEEK = 8;
export const TZ = 'America/Chicago';

export const STATUS: Record<LessonPlan['status'], string> = {
  submitted: 'Waiting for your mentor',
  approved: 'Approved',
  changes: 'Approved with changes',
  revise: 'Revise and resubmit',
};

// The mentor's evaluation checklist, from Melissa's Week 7 Lesson Plan form.
export const PLAN_CHECKS: [string, string][] = [
  ['early', 'Submitted at least 24 hours before class'],
  ['fit', 'Warm-up appropriate for the class and the workout'],
  ['order', 'Movements, order, and timing make sense'],
  ['clear', 'Instructions are short and clear; demonstrations are planned'],
  ['purpose', 'Purpose of each movement is stated (from Week 8, tied to the workout)'],
  ['safety', 'Safety and limitations plan is sound'],
  ['bounds', 'Stays within approved boundaries (no on-the-fly changes)'],
];

const text = (f: FormData, k: string, max = 2000) => String(f.get(k) ?? '').trim().slice(0, max);

function rows(f: FormData, prefix: string, n: number): WarmupRow[] {
  const out: WarmupRow[] = [];
  for (let i = 1; i <= n; i++) {
    const row = { movement: text(f, `${prefix}m${i}`, 200), time: text(f, `${prefix}t${i}`, 100), demo: text(f, `${prefix}d${i}`, 400), purpose: text(f, `${prefix}p${i}`, 400) };
    if (row.movement || row.time || row.demo || row.purpose) out.push(row);
  }
  return out;
}

export function planFromForm(f: FormData): Plan {
  return {
    workout: text(f, 'workout'),
    warmup: rows(f, 'w', WARMUP_ROWS),
    demands: text(f, 'demands'),
    specific: rows(f, 's', SPECIFIC_ROWS),
    connection: text(f, 'connection'),
    safety: text(f, 'safety'),
    semi_private: text(f, 'semi_private'),
    timing: text(f, 'timing'),
    briefing: text(f, 'briefing'),
  };
}

// <input type="datetime-local"> gives a wall-clock time with no zone; the gym
// runs on Houston time.
export function chicagoToIso(local: string): string | null {
  if (!/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}$/.test(local)) return null;
  const guess = new Date(`${local}:00Z`);
  const name = new Intl.DateTimeFormat('en-US', { timeZone: TZ, timeZoneName: 'shortOffset' })
    .formatToParts(guess)
    .find((p) => p.type === 'timeZoneName')?.value ?? 'GMT-6';
  const m = name.match(/GMT([+-]\d+)(?::(\d+))?/);
  const offsetMin = m ? Number(m[1]) * 60 + Math.sign(Number(m[1])) * Number(m[2] ?? 0) : -360;
  return new Date(guess.getTime() - offsetMin * 60000).toISOString();
}

export function isoToChicagoInput(iso: string): string {
  const p = Object.fromEntries(
    new Intl.DateTimeFormat('en-CA', { timeZone: TZ, year: 'numeric', month: '2-digit', day: '2-digit', hour: '2-digit', minute: '2-digit', hourCycle: 'h23' })
      .formatToParts(new Date(iso))
      .map((x) => [x.type, x.value]),
  );
  return `${p.year}-${p.month}-${p.day}T${p.hour}:${p.minute}`;
}

export function classLabel(iso: string): string {
  return new Date(iso).toLocaleString('en-US', { timeZone: TZ, weekday: 'short', month: 'short', day: 'numeric', hour: 'numeric', minute: '2-digit' });
}

export function hoursAhead(p: LessonPlan): number {
  return (new Date(p.class_at).getTime() - new Date(p.submitted_at).getTime()) / 3600000;
}
