⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Score⟩ ← •Import "scrabble_score.bqn"

suite ⇐ ⟨
  {
    description ⇐ "lowercase letter"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Score "a"}
  }
  {
    description ⇐ "uppercase letter"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Score "A"}
  }
  {
    description ⇐ "valuable letter"
    Test ⇐ {𝕊 ·: 4 assert.ShouldEqual Score "f"}
  }
  {
    description ⇐ "short word"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Score "at"}
  }
  {
    description ⇐ "short, valuable word"
    Test ⇐ {𝕊 ·: 12 assert.ShouldEqual Score "zoo"}
  }
  {
    description ⇐ "medium word"
    Test ⇐ {𝕊 ·: 6 assert.ShouldEqual Score "street"}
  }
  {
    description ⇐ "medium, valuable word"
    Test ⇐ {𝕊 ·: 22 assert.ShouldEqual Score "quirky"}
  }
  {
    description ⇐ "long, mixed-case word"
    Test ⇐ {𝕊 ·: 41 assert.ShouldEqual Score "OxyphenButazone"}
  }
  {
    description ⇐ "english-like word"
    Test ⇐ {𝕊 ·: 8 assert.ShouldEqual Score "pinata"}
  }
  {
    description ⇐ "empty input"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Score ""}
  }
  {
    description ⇐ "entire alphabet available"
    Test ⇐ {𝕊 ·: 87 assert.ShouldEqual Score "abcdefghijklmnopqrstuvwxyz"}
  }
⟩
