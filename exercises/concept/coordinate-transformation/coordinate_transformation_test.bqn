⟨assert⟩ ← •Import "unittest.bqn"
⟨Same_distance, _thrice, _shift, _staying⟩ ← •Import "coordinate_transformation.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Compare two positions: on different sides"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 4 Same_distance ¯4}
  }
  {
    description ⇐ "Compare two positions: different distances"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 4 Same_distance 5}
  }
  {
    description ⇐ "Compare two positions: the same position"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 3 Same_distance 3}
  }
  {
    description ⇐ "Move three times: double it"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 40 assert.ShouldEqual 2⊸× _thrice 5}
  }
  {
    description ⇐ "Move three times: move it to the right"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 8 assert.ShouldEqual 1⊸+ _thrice 5}
  }
  {
    description ⇐ "Measure a move: double it"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual 2⊸× _shift 5}
  }
  {
    description ⇐ "Measure a move: move it to the right"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual 3⊸+ _shift 10}
  }
  {
    description ⇐ "Measure a move: move it to the left"
    task ⇐ 3
    Test ⇐ {𝕊 ·: ¯1 assert.ShouldEqual {𝕩-1} _shift 4}
  }
  {
    description ⇐ "Choose the points that stay: take the absolute value"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 3‿0 assert.ShouldEqual | _staying ¯2‿3‿0}
  }
  {
    description ⇐ "Choose the points that stay: no point stays"
    task ⇐ 4
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual 1⊸+ _staying 1‿2}
  }
⟩
