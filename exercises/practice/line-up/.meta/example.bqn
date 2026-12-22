Suffix ← {
  d ← 10|𝕩
  teen ← 1=10|⌊𝕩÷10                         # 11th, 12th, 13th
  (d×(d≤3)∧¬teen)⊑"th"‿"st"‿"nd"‿"rd"
}

Format ⇐ {name 𝕊 n: ∾⟨name, ", you are the ", •Fmt n, Suffix n, " customer we serve today. Thank you!"⟩}
