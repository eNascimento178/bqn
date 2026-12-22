⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Can_chain⟩ ← •Import "dominoes.bqn"

suite ⇐ ⟨
  {
    description ⇐ "empty input = empty output"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Can_chain ⟨⟩}
  }
  {
    description ⇐ "singleton input = singleton output"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Can_chain ⟨1‿1⟩}
  }
  {
    description ⇐ "singleton that can't be chained"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Can_chain ⟨1‿2⟩}
  }
  {
    description ⇐ "three elements"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Can_chain ⟨1‿2, 3‿1, 2‿3⟩}
  }
  {
    description ⇐ "can reverse dominoes"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Can_chain ⟨1‿2, 1‿3, 2‿3⟩}
  }
  {
    description ⇐ "can't be chained"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Can_chain ⟨1‿2, 4‿1, 2‿3⟩}
  }
  {
    description ⇐ "disconnected - simple"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Can_chain ⟨1‿1, 2‿2⟩}
  }
  {
    description ⇐ "disconnected - double loop"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Can_chain ⟨1‿2, 2‿1, 3‿4, 4‿3⟩}
  }
  {
    description ⇐ "disconnected - single isolated"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Can_chain ⟨1‿2, 2‿3, 3‿1, 4‿4⟩}
  }
  {
    description ⇐ "need backtrack"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Can_chain ⟨1‿2, 2‿3, 3‿1, 2‿4, 2‿4⟩}
  }
  {
    description ⇐ "separate loops"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Can_chain ⟨1‿2, 2‿3, 3‿1, 1‿1, 2‿2, 3‿3⟩}
  }
  {
    description ⇐ "nine elements"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Can_chain ⟨1‿2, 5‿3, 3‿1, 1‿2, 2‿4, 1‿6, 2‿3, 3‿4, 5‿6⟩}
  }
  {
    description ⇐ "separate three-domino loops"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Can_chain ⟨1‿2, 2‿3, 3‿1, 4‿5, 5‿6, 6‿4⟩}
  }
⟩
