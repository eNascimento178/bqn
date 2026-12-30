# One test for each outcome. Some of them fail on purpose.
⟨assert, RunTests⟩ ← •Import "../unittest.bqn"

Half ← {"not an even number" ! 0=2|𝕩 ⋄ 𝕩÷2}

•args RunTests ⟨
  {
    description ⇐ "a test that passes"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Half 4}
  }
  {
    description ⇐ "a wrong value"
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Half 4}
  }
  {
    description ⇐ "an error in the solution"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Half 3}
  }
  {
    description ⇐ "an error that is expected"
    Throws ⇐ {𝕊 ·: Half 3}
  }
  {
    description ⇐ "an expected error that does not happen"
    Throws ⇐ {𝕊 ·: Half 4}
  }
  {
    description ⇐ "a wrong value before an expected error"
    Test ⇐ {𝕊 ·:
      3 assert.ShouldEqual Half 4
      {𝕊 ·: Half 3} assert._shouldError @
    }
  }
  {
    description ⇐ "an ignored test"
    ignore ⇐ 1                       # Change this value to 0 to run this test
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual Half 10}
  }
  {
    description ⇐ "a test with names of its own"
    args     ⇐ {number ⇐ 10}
    expected ⇐ 5
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Half args.number}
  }
  {
    description ⇐ "more than one check"
    Test ⇐ {𝕊 ·:
      1 assert.ShouldEqual Half 2
      4 assert.ShouldEqual Half 6
    }
  }
⟩
