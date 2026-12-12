// Turns an end-of-week evaluation form into the row week_evaluations stores:
// ratings keyed by evaluation item id (1-3), plus the three free-text fields.
export function evaluationFields(formData: FormData) {
  const ratings: Record<string, number> = {};
  for (const [k, v] of formData.entries()) {
    const n = Number(v);
    if (k.startsWith('r:') && /^[0-9a-f-]{36}$/.test(k.slice(2)) && n >= 1 && n <= 3) ratings[k.slice(2)] = n;
  }
  const text = (k: string) => String(formData.get(k) ?? '').trim().slice(0, 4000);
  return { ratings, strengths: text('strengths'), develop: text('develop'), next_focus: text('next_focus'), updated_at: new Date().toISOString() };
}
