⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Sum⟩ ← •Import "sum_of_multiples.bqn"

suite ⇐ ⟨
  {
    description ⇐ "no multiples within limit"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 3‿5 Sum 1}
  }
  {
    description ⇐ "one factor has multiples within limit"
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual 3‿5 Sum 4}
  }
  {
    description ⇐ "more than one multiple within limit"
    Test ⇐ {𝕊 ·: 9 assert.ShouldEqual ⟨3⟩ Sum 7}
  }
  {
    description ⇐ "more than one factor with multiples within limit"
    Test ⇐ {𝕊 ·: 23 assert.ShouldEqual 3‿5 Sum 10}
  }
  {
    description ⇐ "each multiple is only counted once"
    Test ⇐ {𝕊 ·: 2318 assert.ShouldEqual 3‿5 Sum 100}
  }
  {
    description ⇐ "a much larger limit"
    Test ⇐ {𝕊 ·: 233168 assert.ShouldEqual 3‿5 Sum 1000}
  }
  {
    description ⇐ "three factors"
    Test ⇐ {𝕊 ·: 51 assert.ShouldEqual 7‿13‿17 Sum 20}
  }
  {
    description ⇐ "factors not relatively prime"
    Test ⇐ {𝕊 ·: 30 assert.ShouldEqual 4‿6 Sum 15}
  }
  {
    description ⇐ "some pairs of factors relatively prime and some not"
    Test ⇐ {𝕊 ·: 4419 assert.ShouldEqual 5‿6‿8 Sum 150}
  }
  {
    description ⇐ "one factor is a multiple of another"
    Test ⇐ {𝕊 ·: 275 assert.ShouldEqual 5‿25 Sum 51}
  }
  {
    description ⇐ "much larger factors"
    Test ⇐ {𝕊 ·: 2203160 assert.ShouldEqual 43‿47 Sum 10000}
  }
  {
    description ⇐ "all numbers are multiples of 1"
    Test ⇐ {𝕊 ·: 4950 assert.ShouldEqual ⟨1⟩ Sum 100}
  }
  {
    description ⇐ "no factors means an empty sum"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual ⟨⟩ Sum 10000}
  }
  {
    description ⇐ "the only multiple of 0 is 0"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual ⟨0⟩ Sum 1}
  }
  {
    description ⇐ "the factor 0 does not affect the sum of multiples of other factors"
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual 3‿0 Sum 4}
  }
  {
    description ⇐ "solutions using include-exclude must extend to cardinality greater than 3"
    Test ⇐ {𝕊 ·: 39614537 assert.ShouldEqual 2‿3‿5‿7‿11 Sum 10000}
  }
⟩
