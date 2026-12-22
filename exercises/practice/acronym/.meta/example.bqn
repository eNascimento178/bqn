letters ← ⥊"aA"+⌜↕26
Abbreviate ⇐ {
  word ← 𝕩∊letters∾"'"                   # apostrophes belong to the word
  first ← (word∧¬»word)/𝕩
  first-32×'a'≤first
}
