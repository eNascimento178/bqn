⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Square_of_sum, Sum_of_squares, Difference_of_squares⟩ ← •Import "difference_of_squares.bqn"

suite ⇐ ⟨
  {
    description ⇐ "square of sum 1"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Square_of_sum 1}
  }
  {
    description ⇐ "square of sum 5"
    Test ⇐ {𝕊 ·: 225 assert.ShouldEqual Square_of_sum 5}
  }
  {
    description ⇐ "square of sum 100"
    Test ⇐ {𝕊 ·: 25502500 assert.ShouldEqual Square_of_sum 100}
  }
  {
    description ⇐ "sum of squares 1"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Sum_of_squares 1}
  }
  {
    description ⇐ "sum of squares 5"
    Test ⇐ {𝕊 ·: 55 assert.ShouldEqual Sum_of_squares 5}
  }
  {
    description ⇐ "sum of squares 100"
    Test ⇐ {𝕊 ·: 338350 assert.ShouldEqual Sum_of_squares 100}
  }
  {
    description ⇐ "difference of squares 1"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Difference_of_squares 1}
  }
  {
    description ⇐ "difference of squares 5"
    Test ⇐ {𝕊 ·: 170 assert.ShouldEqual Difference_of_squares 5}
  }
  {
    description ⇐ "difference of squares 100"
    Test ⇐ {𝕊 ·: 25164150 assert.ShouldEqual Difference_of_squares 100}
  }
⟩
