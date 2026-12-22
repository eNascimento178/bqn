⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Slices⟩ ← •Import "series.bqn"

suite ⇐ ⟨
  {
    description ⇐ "slices of one from one"
    Test ⇐ {𝕊 ·: ⟨"1"⟩ assert.ShouldEqual "1" Slices 1}
  }
  {
    description ⇐ "slices of one from two"
    Test ⇐ {𝕊 ·: ⟨"1", "2"⟩ assert.ShouldEqual "12" Slices 1}
  }
  {
    description ⇐ "slices of two"
    Test ⇐ {𝕊 ·: ⟨"35"⟩ assert.ShouldEqual "35" Slices 2}
  }
  {
    description ⇐ "slices of two overlap"
    Test ⇐ {𝕊 ·: ⟨"91", "14", "42"⟩ assert.ShouldEqual "9142" Slices 2}
  }
  {
    description ⇐ "slices can include duplicates"
    Test ⇐ {𝕊 ·: ⟨"777", "777", "777", "777"⟩ assert.ShouldEqual "777777" Slices 3}
  }
  {
    description ⇐ "slices of a long series"
    Test ⇐ {𝕊 ·: ⟨"91849", "18493", "84939", "49390", "93904", "39042", "90424", "04243"⟩ assert.ShouldEqual "918493904243" Slices 5}
  }
  {
    description ⇐ "slice length is too large"
    Test ⇐ {𝕊 ·: "12345" Slices assert._shouldFailWith_ "slice length cannot be greater than series length" 6}
  }
  {
    description ⇐ "slice length is way too large"
    Test ⇐ {𝕊 ·: "12345" Slices assert._shouldFailWith_ "slice length cannot be greater than series length" 42}
  }
  {
    description ⇐ "slice length cannot be zero"
    Test ⇐ {𝕊 ·: "12345" Slices assert._shouldFailWith_ "slice length cannot be zero" 0}
  }
  {
    description ⇐ "slice length cannot be negative"
    Test ⇐ {𝕊 ·: "123" Slices assert._shouldFailWith_ "slice length cannot be negative" ¯1}
  }
  {
    description ⇐ "empty series is invalid"
    Test ⇐ {𝕊 ·: "" Slices assert._shouldFailWith_ "series cannot be empty" 1}
  }
⟩
