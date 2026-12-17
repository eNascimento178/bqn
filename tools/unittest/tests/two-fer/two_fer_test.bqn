⟨Two_fer⟩ ← •Import "two_fer.bqn"

⟨
  {
    description ⇐ "no name given"
    Test ⇐ {𝕊 t: "One for you, one for me." t.Equal Two_fer @}
  }
  {
    description ⇐ "a name given"
    Test ⇐ {𝕊 t: "One for Alice, one for me." t.Equal Two_fer "Alice"}
  }
  {
    description ⇐ "another name given"
    Test ⇐ {𝕊 t: "One for Bob, one for me." t.Equal Two_fer "Bob"}
  }
⟩
