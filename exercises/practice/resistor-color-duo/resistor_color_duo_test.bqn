⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Value⟩ ← •Import "resistor_color_duo.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Brown and black"
    Test ⇐ {𝕊 ·: 10 assert.ShouldEqual Value ⟨"brown", "black"⟩}
  }
  {
    description ⇐ "Blue and grey"
    Test ⇐ {𝕊 ·: 68 assert.ShouldEqual Value ⟨"blue", "grey"⟩}
  }
  {
    description ⇐ "Yellow and violet"
    Test ⇐ {𝕊 ·: 47 assert.ShouldEqual Value ⟨"yellow", "violet"⟩}
  }
  {
    description ⇐ "White and red"
    Test ⇐ {𝕊 ·: 92 assert.ShouldEqual Value ⟨"white", "red"⟩}
  }
  {
    description ⇐ "Orange and orange"
    Test ⇐ {𝕊 ·: 33 assert.ShouldEqual Value ⟨"orange", "orange"⟩}
  }
  {
    description ⇐ "Ignore additional colors"
    Test ⇐ {𝕊 ·: 51 assert.ShouldEqual Value ⟨"green", "brown", "orange"⟩}
  }
  {
    description ⇐ "Black and brown, one-digit"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Value ⟨"black", "brown"⟩}
  }
⟩
