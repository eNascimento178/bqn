⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Is_pangram⟩ ← •Import "pangram.bqn"

suite ⇐ ⟨
  {
    description ⇐ "empty sentence"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_pangram ""}
  }
  {
    description ⇐ "perfect lower case"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_pangram "abcdefghijklmnopqrstuvwxyz"}
  }
  {
    description ⇐ "only lower case"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_pangram "the quick brown fox jumps over the lazy dog"}
  }
  {
    description ⇐ "missing the letter 'x'"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_pangram "a quick movement of the enemy will jeopardize five gunboats"}
  }
  {
    description ⇐ "missing the letter 'h'"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_pangram "five boxing wizards jump quickly at it"}
  }
  {
    description ⇐ "with underscores"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_pangram "the_quick_brown_fox_jumps_over_the_lazy_dog"}
  }
  {
    description ⇐ "with numbers"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_pangram "the 1 quick brown fox jumps over the 2 lazy dogs"}
  }
  {
    description ⇐ "missing letters replaced by numbers"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_pangram "7h3 qu1ck brown fox jumps ov3r 7h3 lazy dog"}
  }
  {
    description ⇐ "mixed case and punctuation"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_pangram """Five quacking Zephyrs jolt my wax bed."""}
  }
  {
    description ⇐ "a-m and A-M are 26 different characters but not a pangram"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_pangram "abcdefghijklm ABCDEFGHIJKLM"}
  }
⟩
