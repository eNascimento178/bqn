First_above ⇐ {limit 𝕊 bacteria: {2 × 𝕩} •_while_ {𝕩 ≤ limit} bacteria}

Hours_to_fill ⇐ {limit 𝕊 bacteria:
  number ← bacteria
  hours ← 0
  {𝕊: number ×↩ 2 ⋄ hours +↩ 1} •_while_ {𝕊: number ≤ limit} @
  hours
}

Growth_log ⇐ {limit 𝕊 bacteria:
  number ← bacteria
  log ← ⟨bacteria⟩
  {𝕊: number ×↩ 2 ⋄ log ∾↩ number} •_while_ {𝕊: number ≤ limit} @
  log
}
