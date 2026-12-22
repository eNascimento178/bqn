numbers ← "no"‿"one"‿"two"‿"three"‿"four"‿"five"‿"six"‿"seven"‿"eight"‿"nine"‿"ten"
Capital ← {(-⟜32)⌾⊑𝕩}
Bottles ← {∾⟨𝕩⊑numbers, " green bottle", (1≠𝕩)/"s"⟩}

Verse ← {
  line ← (Capital Bottles 𝕩)∾" hanging on the wall,"
  ⟨line, line, "And if one green bottle should accidentally fall,", "There'll be "∾(Bottles 𝕩-1)∾" hanging on the wall."⟩
}

Recite ⇐ {start 𝕊 n: 1↓∾{⟨""⟩∾Verse 𝕩}¨start-↕n}
