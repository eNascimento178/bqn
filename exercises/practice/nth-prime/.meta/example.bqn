Prime ⇐ {
  "there is no zeroth prime" ! 𝕩≥1
  limit ← ⌈12+𝕩×1.2×⋆⁼𝕩+2                  # the nth prime is below n×(ln n + ln ln n)
  sieve ← 0‿0∾(limit-2)⥊1
  {sieve ↩ 0¨⌾((𝕩×𝕩+↕0⌈⌈(limit-𝕩×𝕩)÷𝕩)⊸⊏) sieve ⋄ 𝕩+1}•_while_{𝕊 p: limit>p×p} 2
  (𝕩-1)⊑/sieve
}
