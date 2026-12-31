Valid ⇐ {
  digits ← ⌽'0'-˜(𝕩≠' ')/𝕩
  {
    (1<≠𝕩) ∧ ∧´(0≤𝕩)∧𝕩≤9 ?
      doubled ← 𝕩×1+2|↕≠𝕩
      0=10|+´doubled-9×doubled>9 ;
    0
  } digits
}
