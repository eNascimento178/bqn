letters ← "aeioulnrst"‿"dg"‿"bcmp"‿"fhvwy"‿"k"‿"jx"‿"qz"
points ← (≠¨letters)/1‿2‿3‿4‿5‿8‿10
Lower ← {𝕩+32×1="A["⍋𝕩}
Score ⇐ {+´points⊏˜(∾letters)⊐Lower 𝕩}
