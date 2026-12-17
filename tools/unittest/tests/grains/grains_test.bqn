⟨Square, Total⟩ ← •Import "grains.bqn"

⟨
  {
    description ⇐ "grains on square 1"
    Test ⇐ {𝕊 t: 1 t.Equal Square 1}
  }
  {
    description ⇐ "grains on square 2"
    Test ⇐ {𝕊 t: 2 t.Equal Square 2}
  }
  {
    description ⇐ "grains on square 3"
    Test ⇐ {𝕊 t: 4 t.Equal Square 3}
  }
  {
    description ⇐ "grains on square 4"
    Test ⇐ {𝕊 t: 8 t.Equal Square 4}
  }
  {
    description ⇐ "grains on square 16"
    Test ⇐ {𝕊 t: 32768 t.Equal Square 16}
  }
  {
    description ⇐ "grains on square 32"
    Test ⇐ {𝕊 t: 2147483648 t.Equal Square 32}
  }
  {
    description ⇐ "grains on square 64"
    Test ⇐ {𝕊 t: 9.223372036854776e18 t.Equal Square 64}
  }
  {
    description ⇐ "square 0 is invalid"
    error ⇐ 1
    Test ⇐ {𝕊 t: Square 0}
  }
  {
    description ⇐ "negative square is invalid"
    error ⇐ 1
    Test ⇐ {𝕊 t: Square ¯1}
  }
  {
    description ⇐ "square greater than 64 is invalid"
    error ⇐ 1
    Test ⇐ {𝕊 t: Square 65}
  }
  {
    description ⇐ "returns the total number of grains on the board"
    Test ⇐ {𝕊 t: 1.8446744073709552e19 t.Equal Total @}
  }
⟩
