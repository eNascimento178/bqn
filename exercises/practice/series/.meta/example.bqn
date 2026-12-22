Slices ⇐ {series 𝕊 n:
  "series cannot be empty" ! 0<≠series
  "slice length cannot be negative" ! n≥0
  "slice length cannot be zero" ! n≠0
  "slice length cannot be greater than series length" ! n≤≠series
  <˘n↕series
}
