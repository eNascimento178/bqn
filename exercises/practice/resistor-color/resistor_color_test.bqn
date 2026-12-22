⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Color_code, Colors⟩ ← •Import "resistor_color.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Black"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Color_code "black"}
  }
  {
    description ⇐ "White"
    Test ⇐ {𝕊 ·: 9 assert.ShouldEqual Color_code "white"}
  }
  {
    description ⇐ "Orange"
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Color_code "orange"}
  }
  {
    description ⇐ "Colors"
    Test ⇐ {𝕊 ·: ⟨"black", "brown", "red", "orange", "yellow", "green", "blue", "violet", "grey", "white"⟩ assert.ShouldEqual Colors @}
  }
⟩
