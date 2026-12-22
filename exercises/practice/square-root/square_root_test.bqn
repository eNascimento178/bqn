⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Square_root⟩ ← •Import "square_root.bqn"

suite ⇐ ⟨
  {
    description ⇐ "root of 1"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Square_root 1}
  }
  {
    description ⇐ "root of 4"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Square_root 4}
  }
  {
    description ⇐ "root of 25"
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual Square_root 25}
  }
  {
    description ⇐ "root of 81"
    Test ⇐ {𝕊 ·: 9 assert.ShouldEqual Square_root 81}
  }
  {
    description ⇐ "root of 196"
    Test ⇐ {𝕊 ·: 14 assert.ShouldEqual Square_root 196}
  }
  {
    description ⇐ "root of 65025"
    Test ⇐ {𝕊 ·: 255 assert.ShouldEqual Square_root 65025}
  }
⟩
