Factors ⇐ {
  n ← 𝕩 ⋄ d ← 2 ⋄ found ← ⟨⟩
  {𝕊: {0=d|n ? n ↩ n÷d ⋄ found ∾↩ d ; d +↩ 1}} •_while_ {𝕊: n ≥ d×d} @
  found ∾ (n>1)/⋈n                         # what is left is prime
}
