⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Commands⟩ ← •Import "secret_handshake.bqn"

suite ⇐ ⟨
  {
    description ⇐ "wink for 1"
    Test ⇐ {𝕊 ·: ⟨"wink"⟩ assert.ShouldEqual Commands 1}
  }
  {
    description ⇐ "double blink for 10"
    Test ⇐ {𝕊 ·: ⟨"double blink"⟩ assert.ShouldEqual Commands 2}
  }
  {
    description ⇐ "close your eyes for 100"
    Test ⇐ {𝕊 ·: ⟨"close your eyes"⟩ assert.ShouldEqual Commands 4}
  }
  {
    description ⇐ "jump for 1000"
    Test ⇐ {𝕊 ·: ⟨"jump"⟩ assert.ShouldEqual Commands 8}
  }
  {
    description ⇐ "combine two actions"
    Test ⇐ {𝕊 ·: ⟨"wink", "double blink"⟩ assert.ShouldEqual Commands 3}
  }
  {
    description ⇐ "reverse two actions"
    Test ⇐ {𝕊 ·: ⟨"double blink", "wink"⟩ assert.ShouldEqual Commands 19}
  }
  {
    description ⇐ "reversing one action gives the same action"
    Test ⇐ {𝕊 ·: ⟨"jump"⟩ assert.ShouldEqual Commands 24}
  }
  {
    description ⇐ "reversing no actions still gives no actions"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Commands 16}
  }
  {
    description ⇐ "all possible actions"
    Test ⇐ {𝕊 ·: ⟨"wink", "double blink", "close your eyes", "jump"⟩ assert.ShouldEqual Commands 15}
  }
  {
    description ⇐ "reverse all possible actions"
    Test ⇐ {𝕊 ·: ⟨"jump", "close your eyes", "double blink", "wink"⟩ assert.ShouldEqual Commands 31}
  }
  {
    description ⇐ "do nothing for zero"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Commands 0}
  }
⟩
