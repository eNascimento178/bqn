Classify ⇐ {
  "Classification is only possible for positive integers." ! 𝕩≥1
  d ← 1+↕⌊√𝕩
  d ↩ (0=d|𝕩)/d
  sum ← (+´⍷d∾𝕩÷d)-𝕩                       # each divisor and its pair
  (1+×sum-𝕩)⊑"deficient"‿"perfect"‿"abundant"
}
