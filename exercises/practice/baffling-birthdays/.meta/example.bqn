Shared_birthday ⇐ {¬∧´∊5↓¨𝕩}               # the same month and day

Leap ← {(0=4|𝕩)∧(0≠100|𝕩)∨0=400|𝕩}
years ← (¬Leap)¨⊸/1900+↕200
days ← 31‿28‿31‿30‿31‿30‿31‿31‿30‿31‿30‿31
Two ← {¯2↑"0"∾•Fmt 𝕩}

Random_birthdates ⇐ {
  {𝕊·:
    m ← •rand.Range 12
    ∾⟨•Fmt (•rand.Range ≠years)⊑years, "-", Two 1+m, "-", Two 1+•rand.Range m⊑days⟩
  }¨↕𝕩
}

# The exact probability, in percent
Estimated_probability_of_shared_birthday ⇐ {100×1-×´(365-↕𝕩)÷365}
