Split ← {s ← ' '≠𝕩 ⋄ (¯1+s×+`s>»s)⊔𝕩}

Word ← {
  (⊑𝕩∊"aeiou") ∨ ⊑(<2↑𝕩)∊"xr"‿"yt" ? 𝕩∾"ay" ;
  i ← ⊑((𝕩∊"aeiou")∨(𝕩='y')∧0<↕≠𝕩)⊐1  # the first vowel
  i +↩ (i<≠𝕩) ∧ "qu"≡(i-1)↓(i+1)↑𝕩        # qu stays together
  (i↓𝕩)∾(i↑𝕩)∾"ay"
}

Translate ⇐ {1↓∾' '⊸∾¨Word¨Split 𝕩}
