⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Factors⟩ ← •Import "prime_factors.bqn"

suite ⇐ ⟨
  {
    description ⇐ "no factors"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Factors 1}
  }
  {
    description ⇐ "prime number"
    Test ⇐ {𝕊 ·: ⟨2⟩ assert.ShouldEqual Factors 2}
  }
  {
    description ⇐ "another prime number"
    Test ⇐ {𝕊 ·: ⟨3⟩ assert.ShouldEqual Factors 3}
  }
  {
    description ⇐ "square of a prime"
    Test ⇐ {𝕊 ·: 3‿3 assert.ShouldEqual Factors 9}
  }
  {
    description ⇐ "product of first prime"
    Test ⇐ {𝕊 ·: 2‿2 assert.ShouldEqual Factors 4}
  }
  {
    description ⇐ "cube of a prime"
    Test ⇐ {𝕊 ·: 2‿2‿2 assert.ShouldEqual Factors 8}
  }
  {
    description ⇐ "product of second prime"
    Test ⇐ {𝕊 ·: 3‿3‿3 assert.ShouldEqual Factors 27}
  }
  {
    description ⇐ "product of third prime"
    Test ⇐ {𝕊 ·: 5‿5‿5‿5 assert.ShouldEqual Factors 625}
  }
  {
    description ⇐ "product of first and second prime"
    Test ⇐ {𝕊 ·: 2‿3 assert.ShouldEqual Factors 6}
  }
  {
    description ⇐ "product of primes and non-primes"
    Test ⇐ {𝕊 ·: 2‿2‿3 assert.ShouldEqual Factors 12}
  }
  {
    description ⇐ "product of primes"
    Test ⇐ {𝕊 ·: 5‿17‿23‿461 assert.ShouldEqual Factors 901255}
  }
  {
    description ⇐ "factors include a large prime"
    Test ⇐ {𝕊 ·: 11‿9539‿894119 assert.ShouldEqual Factors 93819012551}
  }
⟩
