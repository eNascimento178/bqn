⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Rotate⟩ ← •Import "rotational_cipher.bqn"

suite ⇐ ⟨
  {
    description ⇐ "rotate a by 0, same output as input"
    Test ⇐ {𝕊 ·: "a" assert.ShouldEqual "a" Rotate 0}
  }
  {
    description ⇐ "rotate a by 1"
    Test ⇐ {𝕊 ·: "b" assert.ShouldEqual "a" Rotate 1}
  }
  {
    description ⇐ "rotate a by 26, same output as input"
    Test ⇐ {𝕊 ·: "a" assert.ShouldEqual "a" Rotate 26}
  }
  {
    description ⇐ "rotate m by 13"
    Test ⇐ {𝕊 ·: "z" assert.ShouldEqual "m" Rotate 13}
  }
  {
    description ⇐ "rotate n by 13 with wrap around alphabet"
    Test ⇐ {𝕊 ·: "a" assert.ShouldEqual "n" Rotate 13}
  }
  {
    description ⇐ "rotate capital letters"
    Test ⇐ {𝕊 ·: "TRL" assert.ShouldEqual "OMG" Rotate 5}
  }
  {
    description ⇐ "rotate spaces"
    Test ⇐ {𝕊 ·: "T R L" assert.ShouldEqual "O M G" Rotate 5}
  }
  {
    description ⇐ "rotate numbers"
    Test ⇐ {𝕊 ·: "Xiwxmrk 1 2 3 xiwxmrk" assert.ShouldEqual "Testing 1 2 3 testing" Rotate 4}
  }
  {
    description ⇐ "rotate punctuation"
    Test ⇐ {𝕊 ·: "Gzo'n zvo, Bmviyhv!" assert.ShouldEqual "Let's eat, Grandma!" Rotate 21}
  }
  {
    description ⇐ "rotate all letters"
    Test ⇐ {𝕊 ·: "Gur dhvpx oebja sbk whzcf bire gur ynml qbt." assert.ShouldEqual "The quick brown fox jumps over the lazy dog." Rotate 13}
  }
⟩
