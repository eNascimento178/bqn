⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Measure⟩ ← •Import "two_bucket.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Measure using bucket one of size 3 and bucket two of size 5 - start with bucket one"
    Test ⇐ {𝕊 ·: ⟨4, "one", 5⟩ assert.ShouldEqual Measure ⟨3, 5, 1, "one"⟩}
  }
  {
    description ⇐ "Measure using bucket one of size 3 and bucket two of size 5 - start with bucket two"
    Test ⇐ {𝕊 ·: ⟨8, "two", 3⟩ assert.ShouldEqual Measure ⟨3, 5, 1, "two"⟩}
  }
  {
    description ⇐ "Measure using bucket one of size 7 and bucket two of size 11 - start with bucket one"
    Test ⇐ {𝕊 ·: ⟨14, "one", 11⟩ assert.ShouldEqual Measure ⟨7, 11, 2, "one"⟩}
  }
  {
    description ⇐ "Measure using bucket one of size 7 and bucket two of size 11 - start with bucket two"
    Test ⇐ {𝕊 ·: ⟨18, "two", 7⟩ assert.ShouldEqual Measure ⟨7, 11, 2, "two"⟩}
  }
  {
    description ⇐ "Measure one step using bucket one of size 1 and bucket two of size 3 - start with bucket two"
    Test ⇐ {𝕊 ·: ⟨1, "two", 0⟩ assert.ShouldEqual Measure ⟨1, 3, 3, "two"⟩}
  }
  {
    description ⇐ "Measure using bucket one of size 2 and bucket two of size 3 - start with bucket one and end with bucket two"
    Test ⇐ {𝕊 ·: ⟨2, "two", 2⟩ assert.ShouldEqual Measure ⟨2, 3, 3, "one"⟩}
  }
  {
    description ⇐ "Measure using bucket one much bigger than bucket two"
    Test ⇐ {𝕊 ·: ⟨6, "one", 1⟩ assert.ShouldEqual Measure ⟨5, 1, 2, "one"⟩}
  }
  {
    description ⇐ "Measure using bucket one much smaller than bucket two"
    Test ⇐ {𝕊 ·: ⟨6, "two", 0⟩ assert.ShouldEqual Measure ⟨3, 15, 9, "one"⟩}
  }
  {
    description ⇐ "Not possible to reach the goal"
    Test ⇐ {𝕊 ·: Measure assert._shouldFailWith_ "impossible" ⟨6, 15, 5, "one"⟩}
  }
  {
    description ⇐ "With the same buckets but a different goal, then it is possible"
    Test ⇐ {𝕊 ·: ⟨10, "two", 0⟩ assert.ShouldEqual Measure ⟨6, 15, 9, "one"⟩}
  }
  {
    description ⇐ "Goal larger than both buckets is impossible"
    Test ⇐ {𝕊 ·: Measure assert._shouldFailWith_ "impossible" ⟨5, 7, 8, "one"⟩}
  }
⟩
