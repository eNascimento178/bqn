Response ⇐ {
  text ← (∨`⌾⌽𝕩>' ')/𝕩                   # without whitespace at the end
  question ← "?"≡¯1↑text
  upper ← (text≥'A')∧text≤'Z'
  lower ← (text≥'a')∧text≤'z'
  yell ← (∨´upper)∧¬∨´lower
  {
    0=≠text ? "Fine. Be that way!" ;
    question∧yell ? "Calm down, I know what I'm doing!" ;
    yell ? "Whoa, chill out!" ;
    question ? "Sure." ;
    "Whatever."
  }
}
