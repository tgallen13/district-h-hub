import 'server-only';
import { createClient } from '@/lib/supabase/server';
import type { LessonPlan } from '@/lib/lessonplans';

// The floor track: what the mentor sees and does for one intern's week, and
// what the intern sees back. Row-level security decides who gets what: the
// mentor guide never reaches an intern, and the mentor's end-of-week ratings
// reach the intern only once the week is signed off.

export type ChecklistItem = { id: string; sort: number; section: string; label: string };
export type FloorReview = {
  day: number;
  reviewer: string;
  checked: string[];
  rating: number | null;
  done_well: string;
  work_on: string;
  notes: string;
  updated_at: string;
};
export type EvalItem = { id: string; sort: number; label: string; detail: string };
export type Evaluation = {
  kind: 'mentor' | 'self';
  author: string;
  ratings: Record<string, number>;
  strengths: string;
  develop: string;
  next_focus: string;
  updated_at: string;
};
export type FloorWeek = {
  theme: string;
  selfAssessment: boolean;
  lessonPlans: boolean;
  plans: LessonPlan[];
  evalTitle: string;
  evalNote: string;
  mentorGuide: string | null; // staff only
  checklist: ChecklistItem[];
  reviews: Map<number, FloorReview>;
  evalItems: EvalItem[];
  mentorEval: Evaluation | null;
  selfEval: Evaluation | null;
  reviewers: Map<string, string>;
};

export const RATING = ['', 'Needs work', 'Solid', 'Strong'] as const;
export const LEVEL = ['', 'Needs development', 'Developing', 'Demonstrated'] as const;

export async function loadFloor(userId: string, week: number, staff: boolean): Promise<FloorWeek | null> {
  const supabase = await createClient();
  const [{ data: info }, { data: items }, { data: reviews }, { data: evalItems }, { data: evals }, guide] = await Promise.all([
    supabase.rpc('floor_week_info', { w: week }),
    supabase.from('floor_checklist_items').select('id, sort, section, label').eq('week_n', week).order('sort'),
    supabase.from('floor_reviews').select('day, reviewer, checked, rating, done_well, work_on, notes, updated_at').eq('user_id', userId).eq('week_n', week),
    supabase.from('eval_items').select('id, sort, label, detail').eq('week_n', week).order('sort'),
    supabase.from('week_evaluations').select('kind, author, ratings, strengths, develop, next_focus, updated_at').eq('user_id', userId).eq('week_n', week),
    staff ? supabase.from('floor_weeks').select('mentor_guide').eq('week_n', week).maybeSingle() : Promise.resolve({ data: null }),
  ]);
  const i = ((info ?? []) as { theme: string; self_assessment: boolean; eval_title: string; eval_note: string; lesson_plans?: boolean }[])[0];
  if (!i) return null;
  const { data: plans } = i.lesson_plans
    ? await supabase
        .from('lesson_plans')
        .select('id, class_at, plan, status, submitted_at, reviewer, checks, strong, change, reviewed_at')
        .eq('user_id', userId)
        .eq('week_n', week)
        .order('class_at')
    : { data: [] };
  const lp = (plans ?? []) as LessonPlan[];

  const rv = (reviews ?? []) as FloorReview[];
  const ev = (evals ?? []) as Evaluation[];
  const ids = [...new Set([...rv.map((r) => r.reviewer), ...ev.map((e) => e.author), ...lp.flatMap((p) => (p.reviewer ? [p.reviewer] : []))])];
  const { data: people } = ids.length ? await supabase.from('profiles').select('id, full_name, email').in('id', ids) : { data: [] };

  return {
    theme: i.theme,
    selfAssessment: i.self_assessment,
    lessonPlans: !!i.lesson_plans,
    plans: lp,
    evalTitle: i.eval_title,
    evalNote: i.eval_note,
    mentorGuide: staff ? ((guide.data as { mentor_guide: string } | null)?.mentor_guide ?? '') : null,
    checklist: (items ?? []) as ChecklistItem[],
    reviews: new Map(rv.map((r) => [r.day, r])),
    evalItems: (evalItems ?? []) as EvalItem[],
    mentorEval: ev.find((e) => e.kind === 'mentor') ?? null,
    selfEval: ev.find((e) => e.kind === 'self') ?? null,
    reviewers: new Map(((people ?? []) as { id: string; full_name: string; email: string }[]).map((p) => [p.id, p.full_name || p.email])),
  };
}

// Group checklist items under their section headings, in order.
export function bySection(items: ChecklistItem[]): [string, ChecklistItem[]][] {
  const out: [string, ChecklistItem[]][] = [];
  for (const it of items) {
    const last = out[out.length - 1];
    if (last && last[0] === it.section) last[1].push(it);
    else out.push([it.section, [it]]);
  }
  return out;
}
