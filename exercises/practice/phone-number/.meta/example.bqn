Clean ⇐ {
  "letters not permitted" ! ¬∨´𝕩∊⥊"aA"+⌜↕26
  "punctuations not permitted" ! ∧´𝕩∊"0123456789 +-.()"
  d ← (𝕩∊'0'+↕10)/𝕩
  "must not be fewer than 10 digits" ! 10≤≠d
  "must not be greater than 11 digits" ! 11≥≠d
  "11 digits must start with 1" ! (10=≠d)∨'1'=⊑d
  d ↩ ¯10↑d
  "area code cannot start with zero" ! '0'≠⊑d
  "area code cannot start with one" ! '1'≠⊑d
  "exchange code cannot start with zero" ! '0'≠3⊑d
  "exchange code cannot start with one" ! '1'≠3⊑d
  d
}
