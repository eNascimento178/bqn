Rows ⇐ {
  n ← 𝕩-'A'
  d ← |n-↕1+2×n                            # distance from the middle
  <˘' '+(d=⌜n-d)×('A'+n-d)-' '
}∘⊑
