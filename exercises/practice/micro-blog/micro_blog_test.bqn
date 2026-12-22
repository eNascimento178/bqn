⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Truncate⟩ ← •Import "micro_blog.bqn"

suite ⇐ ⟨
  {
    description ⇐ "English language short"
    Test ⇐ {𝕊 ·: "Hi" assert.ShouldEqual Truncate "Hi"}
  }
  {
    description ⇐ "English language long"
    Test ⇐ {𝕊 ·: "Hello" assert.ShouldEqual Truncate "Hello there"}
  }
  {
    description ⇐ "German language short (broth)"
    Test ⇐ {𝕊 ·: "brühe" assert.ShouldEqual Truncate "brühe"}
  }
  {
    description ⇐ "German language long (bear carpet → beards)"
    Test ⇐ {𝕊 ·: "Bärte" assert.ShouldEqual Truncate "Bärteppich"}
  }
  {
    description ⇐ "Bulgarian language short (good)"
    Test ⇐ {𝕊 ·: "Добър" assert.ShouldEqual Truncate "Добър"}
  }
  {
    description ⇐ "Greek language short (health)"
    Test ⇐ {𝕊 ·: "υγειά" assert.ShouldEqual Truncate "υγειά"}
  }
  {
    description ⇐ "Maths short"
    Test ⇐ {𝕊 ·: "a=πr²" assert.ShouldEqual Truncate "a=πr²"}
  }
  {
    description ⇐ "Maths long"
    Test ⇐ {𝕊 ·: "∅⊊ℕ⊊ℤ" assert.ShouldEqual Truncate "∅⊊ℕ⊊ℤ⊊ℚ⊊ℝ⊊ℂ"}
  }
  {
    description ⇐ "English and emoji short"
    Test ⇐ {𝕊 ·: "Fly 🛫" assert.ShouldEqual Truncate "Fly 🛫"}
  }
  {
    description ⇐ "Emoji short"
    Test ⇐ {𝕊 ·: "💇" assert.ShouldEqual Truncate "💇"}
  }
  {
    description ⇐ "Emoji long"
    Test ⇐ {𝕊 ·: "❄🌡🤧🤒🏥" assert.ShouldEqual Truncate "❄🌡🤧🤒🏥🕰😀"}
  }
  {
    description ⇐ "Royal Flush?"
    Test ⇐ {𝕊 ·: "🃎🂸🃅🃋🃍" assert.ShouldEqual Truncate "🃎🂸🃅🃋🃍🃁🃊"}
  }
⟩
