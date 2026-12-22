⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Hello_world⟩ ← •Import "hello_world.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Say Hi!"
    Test ⇐ {𝕊 ·: "Hello, World!" assert.ShouldEqual Hello_world @}
  }
⟩
