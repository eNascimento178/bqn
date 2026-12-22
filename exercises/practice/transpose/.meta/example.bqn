Transpose ⇐ {
  0=≠𝕩 ? ⟨⟩ ;
  lengths ← ≠¨𝕩
  columns ← <˘⍉>(⌈´lengths)↑¨𝕩              # padded with spaces
  # column j ends with the last line that is longer than j
  {(⌈´(1+↕≠lengths)×lengths>𝕨)↑𝕩}¨⟜columns ↕≠columns
}
