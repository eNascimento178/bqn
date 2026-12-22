categories ← "ones"‿"twos"‿"threes"‿"fours"‿"fives"‿"sixes"‿"full house"‿"four of a kind"‿"little straight"‿"big straight"‿"choice"‿"yacht"
Counts ← {+´˘(1+↕6)=⌜𝕩}
Face ← {𝕨×+´𝕨=𝕩}
scores ← ⟨
  1⊸Face, 2⊸Face, 3⊸Face, 4⊸Face, 5⊸Face, 6⊸Face
  {c ← Counts 𝕩 ⋄ (2‿3≡∧(c>0)/c)×+´𝕩}       # full house
  {c ← Counts 𝕩 ⋄ 4×⊑((c≥4)/1+↕6)∾0}       # four of a kind
  {30×(1+↕5)≡∧𝕩}
  {30×(2+↕5)≡∧𝕩}
  +´
  {50×1=≠⍷𝕩}
⟩

Score ⇐ {dice 𝕊 category: (⊑categories⊐<category)◶scores dice}
