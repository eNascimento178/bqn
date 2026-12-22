⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Say⟩ ← •Import "say.bqn"

suite ⇐ ⟨
  {
    description ⇐ "zero"
    Test ⇐ {𝕊 ·: "zero" assert.ShouldEqual Say 0}
  }
  {
    description ⇐ "one"
    Test ⇐ {𝕊 ·: "one" assert.ShouldEqual Say 1}
  }
  {
    description ⇐ "fourteen"
    Test ⇐ {𝕊 ·: "fourteen" assert.ShouldEqual Say 14}
  }
  {
    description ⇐ "twenty"
    Test ⇐ {𝕊 ·: "twenty" assert.ShouldEqual Say 20}
  }
  {
    description ⇐ "twenty-two"
    Test ⇐ {𝕊 ·: "twenty-two" assert.ShouldEqual Say 22}
  }
  {
    description ⇐ "thirty"
    Test ⇐ {𝕊 ·: "thirty" assert.ShouldEqual Say 30}
  }
  {
    description ⇐ "ninety-nine"
    Test ⇐ {𝕊 ·: "ninety-nine" assert.ShouldEqual Say 99}
  }
  {
    description ⇐ "one hundred"
    Test ⇐ {𝕊 ·: "one hundred" assert.ShouldEqual Say 100}
  }
  {
    description ⇐ "one hundred twenty-three"
    Test ⇐ {𝕊 ·: "one hundred twenty-three" assert.ShouldEqual Say 123}
  }
  {
    description ⇐ "two hundred"
    Test ⇐ {𝕊 ·: "two hundred" assert.ShouldEqual Say 200}
  }
  {
    description ⇐ "nine hundred ninety-nine"
    Test ⇐ {𝕊 ·: "nine hundred ninety-nine" assert.ShouldEqual Say 999}
  }
  {
    description ⇐ "one thousand"
    Test ⇐ {𝕊 ·: "one thousand" assert.ShouldEqual Say 1000}
  }
  {
    description ⇐ "one thousand two hundred thirty-four"
    Test ⇐ {𝕊 ·: "one thousand two hundred thirty-four" assert.ShouldEqual Say 1234}
  }
  {
    description ⇐ "one million"
    Test ⇐ {𝕊 ·: "one million" assert.ShouldEqual Say 1000000}
  }
  {
    description ⇐ "one million two thousand three hundred forty-five"
    Test ⇐ {𝕊 ·: "one million two thousand three hundred forty-five" assert.ShouldEqual Say 1002345}
  }
  {
    description ⇐ "one billion"
    Test ⇐ {𝕊 ·: "one billion" assert.ShouldEqual Say 1000000000}
  }
  {
    description ⇐ "a big number"
    Test ⇐ {𝕊 ·: "nine hundred eighty-seven billion six hundred fifty-four million three hundred twenty-one thousand one hundred twenty-three" assert.ShouldEqual Say 987654321123}
  }
  {
    description ⇐ "numbers below zero are out of range"
    Test ⇐ {𝕊 ·: Say assert._shouldFailWith_ "input out of range" ¯1}
  }
  {
    description ⇐ "numbers above 999,999,999,999 are out of range"
    Test ⇐ {𝕊 ·: Say assert._shouldFailWith_ "input out of range" 1000000000000}
  }
⟩
