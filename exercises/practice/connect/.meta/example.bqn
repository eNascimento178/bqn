# Cells of the board that 𝕩 can reach from its first row
Grow ← {mask 𝕊 r: mask∧r∨(»r)∨(«r)∨(»˘r)∨(«˘r)∨(«˘»r)∨»˘«r}
Spread ← {r ← 𝕨 Grow 𝕩 ⋄ 𝕨 Spread⍟(r≢𝕩) r}
Wins ← {∨´¯1⊏𝕩 Spread 𝕩∧0=↕≠𝕩}

Winner ⇐ {
  board ← >(' '⊸≠)⊸/¨𝕩
  {Wins board='O' ? "O" ; Wins ⍉board='X' ? "X" ; ""}
}
