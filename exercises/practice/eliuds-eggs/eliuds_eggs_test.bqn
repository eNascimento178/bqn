⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Egg_count⟩ ← •Import "eliuds_eggs.bqn"

suite ⇐ ⟨
  {
    description ⇐ "0 eggs"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Egg_count 0}
  }
  {
    description ⇐ "1 egg"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Egg_count 16}
  }
  {
    description ⇐ "4 eggs"
    Test ⇐ {𝕊 ·: 4 assert.ShouldEqual Egg_count 89}
  }
  {
    description ⇐ "13 eggs"
    Test ⇐ {𝕊 ·: 13 assert.ShouldEqual Egg_count 2000000000}
  }
⟩
