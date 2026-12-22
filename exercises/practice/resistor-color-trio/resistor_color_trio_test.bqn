⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Label⟩ ← •Import "resistor_color_trio.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Orange and orange and black"
    Test ⇐ {𝕊 ·: ⟨33, "ohms"⟩ assert.ShouldEqual Label ⟨"orange", "orange", "black"⟩}
  }
  {
    description ⇐ "Blue and grey and brown"
    Test ⇐ {𝕊 ·: ⟨680, "ohms"⟩ assert.ShouldEqual Label ⟨"blue", "grey", "brown"⟩}
  }
  {
    description ⇐ "Red and black and red"
    Test ⇐ {𝕊 ·: ⟨2, "kiloohms"⟩ assert.ShouldEqual Label ⟨"red", "black", "red"⟩}
  }
  {
    description ⇐ "Green and brown and orange"
    Test ⇐ {𝕊 ·: ⟨51, "kiloohms"⟩ assert.ShouldEqual Label ⟨"green", "brown", "orange"⟩}
  }
  {
    description ⇐ "Yellow and violet and yellow"
    Test ⇐ {𝕊 ·: ⟨470, "kiloohms"⟩ assert.ShouldEqual Label ⟨"yellow", "violet", "yellow"⟩}
  }
  {
    description ⇐ "Blue and violet and blue"
    Test ⇐ {𝕊 ·: ⟨67, "megaohms"⟩ assert.ShouldEqual Label ⟨"blue", "violet", "blue"⟩}
  }
  {
    description ⇐ "Minimum possible value"
    Test ⇐ {𝕊 ·: ⟨0, "ohms"⟩ assert.ShouldEqual Label ⟨"black", "black", "black"⟩}
  }
  {
    description ⇐ "Maximum possible value"
    Test ⇐ {𝕊 ·: ⟨99, "gigaohms"⟩ assert.ShouldEqual Label ⟨"white", "white", "white"⟩}
  }
  {
    description ⇐ "First two colors make an invalid octal number"
    Test ⇐ {𝕊 ·: ⟨8, "ohms"⟩ assert.ShouldEqual Label ⟨"black", "grey", "black"⟩}
  }
  {
    description ⇐ "Ignore extra colors"
    Test ⇐ {𝕊 ·: ⟨650, "kiloohms"⟩ assert.ShouldEqual Label ⟨"blue", "green", "yellow", "orange"⟩}
  }
⟩
