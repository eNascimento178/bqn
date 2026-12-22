⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Score⟩ ← •Import "darts.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Missed target"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual ¯9 Score 9}
  }
  {
    description ⇐ "On the outer circle"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 0 Score 10}
  }
  {
    description ⇐ "On the middle circle"
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual ¯5 Score 0}
  }
  {
    description ⇐ "On the inner circle"
    Test ⇐ {𝕊 ·: 10 assert.ShouldEqual 0 Score ¯1}
  }
  {
    description ⇐ "Exactly on center"
    Test ⇐ {𝕊 ·: 10 assert.ShouldEqual 0 Score 0}
  }
  {
    description ⇐ "Near the center"
    Test ⇐ {𝕊 ·: 10 assert.ShouldEqual ¯0.1 Score ¯0.1}
  }
  {
    description ⇐ "Just within the inner circle"
    Test ⇐ {𝕊 ·: 10 assert.ShouldEqual 0.7 Score 0.7}
  }
  {
    description ⇐ "Just outside the inner circle"
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual 0.8 Score ¯0.8}
  }
  {
    description ⇐ "Just within the middle circle"
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual ¯3.5 Score 3.5}
  }
  {
    description ⇐ "Just outside the middle circle"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ¯3.6 Score ¯3.6}
  }
  {
    description ⇐ "Just within the outer circle"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ¯7 Score 7}
  }
  {
    description ⇐ "Just outside the outer circle"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 7.1 Score ¯7.1}
  }
  {
    description ⇐ "Asymmetric position between the inner and middle circles"
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual 0.5 Score ¯4}
  }
⟩
