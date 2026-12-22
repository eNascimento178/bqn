Split ← {𝕨 𝕊 text: s ← ¬text∊𝕨 ⋄ (¯1+s×+`s>»s)⊔text}

Solve ⇐ {
  left‿right ← "=" Split 𝕩
  Terms ← " +" Split ⊢
  words ← (Terms left)∾Terms right
  signs ← (≠¨Terms¨left‿right)/1‿¯1
  letters ← ⍷∾words
  # each letter is worth the sum of its place values, negative on the right
  weight ← +´signs×{+´˘(letters=⌜𝕩)×⎉1⌽10⋆↕≠𝕩}¨words
  lead ← letters∊⊑¨words
  # the heaviest letters first, so that the bound below cuts early
  order ← ⍒|weight
  w ← order⊏weight ⋄ l ← order⊏lead ⋄ n ← ≠w
  bound ← 9×(+`⌾⌽|w)∾0                     # the most the letters from i on can add
  Go ← {𝕊 i‿used‿sum‿digits: i=n ? {sum=0 ? digits ; @} ; Try 𝕩}
  Try ← {𝕊 i‿used‿sum‿digits:
    cands ← (¬used∨(i⊑l)∧0=↕10)/↕10
    result ← @ ⋄ k ← 0
    {𝕊:
      d ← k⊑cands ⋄ s ← sum+d×i⊑w
      {(|s)≤(i+1)⊑bound ? result ↩ Go ⟨i+1, 1⌾(d⊸⊑)used, s, digits∾d⟩ ; @}
      k +↩ 1
    } •_while_ {𝕊: (result≡@)∧k<≠cands} @
    result
  }
  digits ← Go ⟨0, 10⥊0, 0, ⟨⟩⟩
  {𝕩≡@ ? ⟨⟩ ; ∧(⥊¨order⊏letters)⋈¨𝕩} digits
}
