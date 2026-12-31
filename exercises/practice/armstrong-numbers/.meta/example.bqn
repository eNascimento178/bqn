Is_armstrong_number ⇐ {
  digits ← (•Fmt 𝕩)-'0'
  𝕩 = +´digits⋆≠digits
}
