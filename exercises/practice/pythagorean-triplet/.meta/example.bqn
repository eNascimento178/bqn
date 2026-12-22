# With a+b+c = n and a²+b² = c², b = n×(n-2a) ÷ 2×(n-a)
Triplets_with_sum ⇐ {𝕊 n:
  a ← 1+↕⌊n÷3
  b ← (n×n-2×a)÷2×n-a
  ok ← (b=⌊b)∧a<b
  {𝕊 a‿b: a‿b‿(n-a+b)}¨ (ok/a)⋈¨ok/b
}
