⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Valid⟩ ← •Import "luhn.bqn"

suite ⇐ ⟨
  {
    description ⇐ "single digit strings can not be valid"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Valid "1"}
  }
  {
    description ⇐ "a single zero is invalid"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Valid "0"}
  }
  {
    description ⇐ "a simple valid SIN that remains valid if reversed"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Valid "059"}
  }
  {
    description ⇐ "a simple valid SIN that becomes invalid if reversed"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Valid "59"}
  }
  {
    description ⇐ "a valid Canadian SIN"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Valid "055 444 285"}
  }
  {
    description ⇐ "invalid Canadian SIN"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Valid "055 444 286"}
  }
  {
    description ⇐ "invalid credit card"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Valid "8273 1232 7352 0569"}
  }
  {
    description ⇐ "invalid long number with an even remainder"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Valid "1 2345 6789 1234 5678 9012"}
  }
  {
    description ⇐ "invalid long number with a remainder divisible by 5"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Valid "1 2345 6789 1234 5678 9013"}
  }
  {
    description ⇐ "valid number with an even number of digits"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Valid "095 245 88"}
  }
  {
    description ⇐ "valid number with an odd number of spaces"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Valid "234 567 891 234"}
  }
  {
    description ⇐ "valid strings with a non-digit added at the end become invalid"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Valid "059a"}
  }
  {
    description ⇐ "valid strings with punctuation included become invalid"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Valid "055-444-285"}
  }
  {
    description ⇐ "valid strings with symbols included become invalid"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Valid "055# 444$ 285"}
  }
  {
    description ⇐ "single zero with space is invalid"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Valid " 0"}
  }
  {
    description ⇐ "more than a single zero is valid"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Valid "0000 0"}
  }
  {
    description ⇐ "input digit 9 is correctly converted to output digit 9"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Valid "091"}
  }
  {
    description ⇐ "very long input is valid"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Valid "9999999999 9999999999 9999999999 9999999999"}
  }
  {
    description ⇐ "valid luhn with an odd number of digits and non zero first digit"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Valid "109"}
  }
  {
    description ⇐ "using ascii value for non-doubled non-digit isn't allowed"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Valid "055b 444 285"}
  }
  {
    description ⇐ "using ascii value for doubled non-digit isn't allowed"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Valid ":9"}
  }
  {
    description ⇐ "non-numeric, non-space char in the middle with a sum that's divisible by 10 isn't allowed"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Valid "59%59"}
  }
⟩
