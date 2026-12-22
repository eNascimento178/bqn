⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Drinks_water, Owns_zebra⟩ ← •Import "zebra_puzzle.bqn"

suite ⇐ ⟨
  {
    description ⇐ "resident who drinks water"
    Test ⇐ {𝕊 ·: "Norwegian" assert.ShouldEqual Drinks_water @}
  }
  {
    description ⇐ "resident who owns zebra"
    Test ⇐ {𝕊 ·: "Japanese" assert.ShouldEqual Owns_zebra @}
  }
⟩
