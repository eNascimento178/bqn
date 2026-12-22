⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Reverse⟩ ← •Import "reverse_string.bqn"

suite ⇐ ⟨
  {
    description ⇐ "an empty string"
    Test ⇐ {𝕊 ·: "" assert.ShouldEqual Reverse ""}
  }
  {
    description ⇐ "a word"
    Test ⇐ {𝕊 ·: "tobor" assert.ShouldEqual Reverse "robot"}
  }
  {
    description ⇐ "a capitalized word"
    Test ⇐ {𝕊 ·: "nemaR" assert.ShouldEqual Reverse "Ramen"}
  }
  {
    description ⇐ "a sentence with punctuation"
    Test ⇐ {𝕊 ·: "!yrgnuh m'I" assert.ShouldEqual Reverse "I'm hungry!"}
  }
  {
    description ⇐ "a palindrome"
    Test ⇐ {𝕊 ·: "racecar" assert.ShouldEqual Reverse "racecar"}
  }
  {
    description ⇐ "an even-sized word"
    Test ⇐ {𝕊 ·: "reward" assert.ShouldEqual Reverse "drawer"}
  }
  {
    description ⇐ "wide characters"
    Test ⇐ {𝕊 ·: "猫子" assert.ShouldEqual Reverse "子猫"}
  }
⟩
