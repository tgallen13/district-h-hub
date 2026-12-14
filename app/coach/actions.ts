'use server';

import { revalidatePath } from 'next/cache';
import { redirect } from 'next/navigation';
import { createClient } from '@/lib/supabase/server';
import { requireRole } from '@/lib/auth';
import { evaluationFields } from '@/lib/evaluation';
import { PLAN_CHECKS } from '@/lib/lessonplans';

// The database only accepts a sign-off for the intern's open week and only an
// undo of their latest sign-off, so weeks always unlock in order.

export async function signOff(formData: FormData) {
  const me = await requireRole(['admin', 'coach']);
  const internId = String(formData.get('internId'));
  const weekN = Number(formData.get('weekN'));
  const note = String(formData.get('note') ?? '').trim().slice(0, 4000);
  const supabase = await createClient();
  const { error } = await supabase.from('week_signoffs').insert({ user_id: internId, week_n: weekN, signed_by: me.id, note });
  revalidatePath('/coach');
  revalidatePath(`/coach/${internId}`);
  redirect(`/coach/${internId}?week=${error ? weekN : Math.min(weekN + 1, 24)}${error ? '&e=signoff' : ''}`);
}

export async function undoSignoff(formData: FormData) {
  await requireRole(['admin', 'coach']);
  const internId = String(formData.get('internId'));
  const weekN = Number(formData.get('weekN'));
  const supabase = await createClient();
  await supabase.from('week_signoffs').delete().eq('user_id', internId).eq('week_n', weekN);
  revalidatePath('/coach');
  revalidatePath(`/coach/${internId}`);
  redirect(`/coach/${internId}?week=${weekN}`);
}

// Leadership's weekly read of reflections: mark reviewed (or reopen) with an
// optional note the learner sees under their answer.
export async function reviewReflection(formData: FormData) {
  await requireRole(['admin', 'coach']);
  const learner = String(formData.get('userId'));
  const questionId = String(formData.get('questionId'));
  const note = String(formData.get('note') ?? '').trim().slice(0, 2000);
  const done = formData.get('done') !== '0';
  const supabase = await createClient();
  await supabase.rpc('review_reflection', { learner, q_id: questionId, note, done });
  revalidatePath('/coach/reflections');
}

// Floor track: the mentor's review of one floor day. The database only accepts
// it for the intern's open week.
export async function saveFloorReview(formData: FormData) {
  const me = await requireRole(['admin', 'coach']);
  const internId = String(formData.get('internId'));
  const weekN = Number(formData.get('weekN'));
  const day = Number(formData.get('day'));
  const rating = Number(formData.get('rating'));
  const text = (k: string) => String(formData.get(k) ?? '').trim().slice(0, 2000);
  const uuid = /^[0-9a-f-]{36}$/;
  const checked = formData.getAll('checked').map(String).filter((v) => uuid.test(v));
  const supabase = await createClient();
  await supabase.from('floor_reviews').upsert({
    user_id: internId,
    week_n: weekN,
    day: day >= 1 && day <= 3 ? day : 1,
    reviewer: me.id,
    checked,
    rating: rating >= 1 && rating <= 3 ? rating : null,
    done_well: text('done_well'),
    work_on: text('work_on'),
    notes: text('notes'),
    updated_at: new Date().toISOString(),
  });
  revalidatePath(`/coach/${internId}`);
  redirect(`/coach/${internId}?week=${weekN}`);
}

// End-of-week evaluation by the mentor. Required before sign-off in weeks
// that have one.
export async function saveEvaluation(formData: FormData) {
  const me = await requireRole(['admin', 'coach']);
  const internId = String(formData.get('internId'));
  const weekN = Number(formData.get('weekN'));
  const supabase = await createClient();
  await supabase.from('week_evaluations').upsert({
    user_id: internId,
    week_n: weekN,
    kind: 'mentor',
    author: me.id,
    ...evaluationFields(formData),
  });
  revalidatePath(`/coach/${internId}`);
  redirect(`/coach/${internId}?week=${weekN}`);
}

// The mentor's decision on a lesson plan. The database stamps the reviewer and
// time and won't let the review touch the intern's plan.
export async function reviewLessonPlan(formData: FormData) {
  await requireRole(['admin', 'coach']);
  const internId = String(formData.get('internId'));
  const weekN = Number(formData.get('weekN'));
  const planId = String(formData.get('planId'));
  const status = String(formData.get('status'));
  if (!['approved', 'changes', 'revise'].includes(status)) return;
  const keys = new Set(PLAN_CHECKS.map(([k]) => k));
  const text = (k: string) => String(formData.get(k) ?? '').trim().slice(0, 2000);
  const supabase = await createClient();
  await supabase
    .from('lesson_plans')
    .update({ status, checks: formData.getAll('checks').map(String).filter((k) => keys.has(k)), strong: text('strong'), change: text('change') })
    .eq('id', planId)
    .eq('user_id', internId);
  revalidatePath(`/coach/${internId}`);
  redirect(`/coach/${internId}?week=${weekN}`);
}
