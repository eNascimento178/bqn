# One test for each outcome. Some of them fail on purpose.
Half ← {"not an even number" ! 0=2|𝕩 ⋄ 𝕩÷2}

⟨
  {
    description ⇐ "a test that passes"
    Test ⇐ {𝕊 t: 2 t.Equal Half 4}
  }
  {
    description ⇐ "a wrong value"
    Test ⇐ {𝕊 t: 3 t.Equal Half 4}
  }
  {
    description ⇐ "an error in the solution"
    Test ⇐ {𝕊 t: 2 t.Equal Half 3}
  }
  {
    description ⇐ "an error that is expected"
    error ⇐ 1
    Test ⇐ {𝕊 t: Half 3}
  }
  {
    description ⇐ "an expected error that does not happen"
    error ⇐ 1
    Test ⇐ {𝕊 t: Half 4}
  }
  {
    description ⇐ "a wrong value is not the expected error"
    error ⇐ 1
    Test ⇐ {𝕊 t: 3 t.Equal Half 4}
  }
  {
    description ⇐ "an ignored test"
    ignore ⇐ 1                       # Change this value to 0 to run this test
    Test ⇐ {𝕊 t: 5 t.Equal Half 10}
  }
  {
    description ⇐ "a test with names of its own"
    args     ⇐ {number ⇐ 10}
    expected ⇐ 5
    Test ⇐ {𝕊 t: expected t.Equal Half args.number}
  }
  {
    description ⇐ "more than one check"
    Test ⇐ {𝕊 t:
      1 t.Equal Half 2
      4 t.Equal Half 6
    }
  }
⟩
