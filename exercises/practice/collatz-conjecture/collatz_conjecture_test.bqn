⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Steps⟩ ← •Import "collatz_conjecture.bqn"

suite ⇐ ⟨
  {
    description ⇐ "zero steps for one"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Steps 1}
  }
  {
    description ⇐ "divide if even"
    Test ⇐ {𝕊 ·: 4 assert.ShouldEqual Steps 16}
  }
  {
    description ⇐ "even and odd steps"
    Test ⇐ {𝕊 ·: 9 assert.ShouldEqual Steps 12}
  }
  {
    description ⇐ "large number of even and odd steps"
    Test ⇐ {𝕊 ·: 152 assert.ShouldEqual Steps 1000000}
  }
  {
    description ⇐ "zero is an error"
    Test ⇐ {𝕊 ·: Steps assert._shouldFailWith_ "Only positive integers are allowed" 0}
  }
  {
    description ⇐ "negative value is an error"
    Test ⇐ {𝕊 ·: Steps assert._shouldFailWith_ "Only positive integers are allowed" ¯15}
  }
⟩
