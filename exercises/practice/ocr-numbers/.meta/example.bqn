font ← >⟨
  " _     _  _     _  _  _  _  _ "
  "| |  | _| _||_||_ |_   ||_||_|"
  "|_|  ||_  _|  | _||_|  ||_| _|"
  "                              "
⟩
Cells ← {r‿c ← ≢𝕩 ⋄ <⎉2 0‿2‿1‿3⍉(r÷4)‿4‿(c÷3)‿3⥊𝕩}  # each digit as a table of 4 by 3
digits ← ⥊Cells font

Convert ⇐ {
  "Number of input lines is not a multiple of four" ! 0=4|≠𝕩
  "Number of input columns is not a multiple of three" ! 0=3|≠⊑𝕩
  1↓∾','⊸∾¨<˘"0123456789?"⊏˜digits⊐Cells>𝕩
}
