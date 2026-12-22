⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Prime⟩ ← •Import "nth_prime.bqn"

suite ⇐ ⟨
  {
    description ⇐ "first prime"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Prime 1}
  }
  {
    description ⇐ "second prime"
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Prime 2}
  }
  {
    description ⇐ "sixth prime"
    Test ⇐ {𝕊 ·: 13 assert.ShouldEqual Prime 6}
  }
  {
    description ⇐ "big prime"
    Test ⇐ {𝕊 ·: 104743 assert.ShouldEqual Prime 10001}
  }
  {
    description ⇐ "there is no zeroth prime"
    Test ⇐ {𝕊 ·: Prime assert._shouldFailWith_ "there is no zeroth prime" 0}
  }
⟩
