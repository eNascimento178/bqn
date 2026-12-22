Rectangles ⇐ {
  0=≠𝕩 ? 0 ;
  b ← >𝕩
  corner ← b='+'
  across ← b∊"+-" ⋄ down ← b∊"+|"
  corners ← (⥊corner)/⥊↕≢b
  # Is there a rectangle from the top left corner 𝕨 to the bottom right corner 𝕩?
  Box ← {
    r1‿c1 𝕊 r2‿c2: (r1≥r2)∨c1≥c2 ? 0 ;
    r1‿c1 𝕊 r2‿c2:
      Row ← {∧´c1↓(c2+1)↑𝕩⊏across}
      Column ← {∧´r1↓(r2+1)↑𝕩⊏˘down}
      (⊑(<r1‿c2)⊑corner)∧(⊑(<r2‿c1)⊑corner)∧(Row r1)∧(Row r2)∧(Column c1)∧Column c2
  }
  +´⥊Box⌜˜corners
}
