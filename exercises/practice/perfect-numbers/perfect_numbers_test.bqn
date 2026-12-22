⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Classify⟩ ← •Import "perfect_numbers.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Smallest perfect number is classified correctly"
    Test ⇐ {𝕊 ·: "perfect" assert.ShouldEqual Classify 6}
  }
  {
    description ⇐ "Medium perfect number is classified correctly"
    Test ⇐ {𝕊 ·: "perfect" assert.ShouldEqual Classify 28}
  }
  {
    description ⇐ "Large perfect number is classified correctly"
    Test ⇐ {𝕊 ·: "perfect" assert.ShouldEqual Classify 33550336}
  }
  {
    description ⇐ "Smallest abundant number is classified correctly"
    Test ⇐ {𝕊 ·: "abundant" assert.ShouldEqual Classify 12}
  }
  {
    description ⇐ "Medium abundant number is classified correctly"
    Test ⇐ {𝕊 ·: "abundant" assert.ShouldEqual Classify 30}
  }
  {
    description ⇐ "Large abundant number is classified correctly"
    Test ⇐ {𝕊 ·: "abundant" assert.ShouldEqual Classify 33550335}
  }
  {
    description ⇐ "Perfect square abundant number is classified correctly"
    Test ⇐ {𝕊 ·: "abundant" assert.ShouldEqual Classify 196}
  }
  {
    description ⇐ "Smallest prime deficient number is classified correctly"
    Test ⇐ {𝕊 ·: "deficient" assert.ShouldEqual Classify 2}
  }
  {
    description ⇐ "Smallest non-prime deficient number is classified correctly"
    Test ⇐ {𝕊 ·: "deficient" assert.ShouldEqual Classify 4}
  }
  {
    description ⇐ "Medium deficient number is classified correctly"
    Test ⇐ {𝕊 ·: "deficient" assert.ShouldEqual Classify 32}
  }
  {
    description ⇐ "Large deficient number is classified correctly"
    Test ⇐ {𝕊 ·: "deficient" assert.ShouldEqual Classify 33550337}
  }
  {
    description ⇐ "Edge case (no factors other than itself) is classified correctly"
    Test ⇐ {𝕊 ·: "deficient" assert.ShouldEqual Classify 1}
  }
  {
    description ⇐ "Zero is rejected (as it is not a positive integer)"
    Test ⇐ {𝕊 ·: Classify assert._shouldFailWith_ "Classification is only possible for positive integers." 0}
  }
  {
    description ⇐ "Negative integer is rejected (as it is not a positive integer)"
    Test ⇐ {𝕊 ·: Classify assert._shouldFailWith_ "Classification is only possible for positive integers." ¯1}
  }
⟩
