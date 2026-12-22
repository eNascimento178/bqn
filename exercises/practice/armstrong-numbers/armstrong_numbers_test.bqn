⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Is_armstrong_number⟩ ← •Import "armstrong_numbers.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Zero is an Armstrong number"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_armstrong_number 0}
  }
  {
    description ⇐ "Single-digit numbers are Armstrong numbers"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_armstrong_number 5}
  }
  {
    description ⇐ "There are no two-digit Armstrong numbers"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_armstrong_number 10}
  }
  {
    description ⇐ "Three-digit number that is an Armstrong number"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_armstrong_number 153}
  }
  {
    description ⇐ "Three-digit number that is not an Armstrong number"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_armstrong_number 100}
  }
  {
    description ⇐ "Four-digit number that is an Armstrong number"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_armstrong_number 9474}
  }
  {
    description ⇐ "Four-digit number that is not an Armstrong number"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_armstrong_number 9475}
  }
  {
    description ⇐ "Seven-digit number that is an Armstrong number"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_armstrong_number 9926315}
  }
  {
    description ⇐ "Seven-digit number that is not an Armstrong number"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_armstrong_number 9926314}
  }
⟩
