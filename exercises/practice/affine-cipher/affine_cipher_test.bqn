⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Encode, Decode⟩ ← •Import "affine_cipher.bqn"

suite ⇐ ⟨
  {
    description ⇐ "encode: encode yes"
    Test ⇐ {𝕊 ·: "xbt" assert.ShouldEqual 5‿7 Encode "yes"}
  }
  {
    description ⇐ "encode: encode no"
    Test ⇐ {𝕊 ·: "fu" assert.ShouldEqual 15‿18 Encode "no"}
  }
  {
    description ⇐ "encode: encode OMG"
    Test ⇐ {𝕊 ·: "lvz" assert.ShouldEqual 21‿3 Encode "OMG"}
  }
  {
    description ⇐ "encode: encode O M G"
    Test ⇐ {𝕊 ·: "hjp" assert.ShouldEqual 25‿47 Encode "O M G"}
  }
  {
    description ⇐ "encode: encode mindblowingly"
    Test ⇐ {𝕊 ·: "rzcwa gnxzc dgt" assert.ShouldEqual 11‿15 Encode "mindblowingly"}
  }
  {
    description ⇐ "encode: encode numbers"
    Test ⇐ {𝕊 ·: "jqgjc rw123 jqgjc rw" assert.ShouldEqual 3‿4 Encode "Testing,1 2 3, testing."}
  }
  {
    description ⇐ "encode: encode deep thought"
    Test ⇐ {𝕊 ·: "iynia fdqfb ifje" assert.ShouldEqual 5‿17 Encode "Truth is fiction."}
  }
  {
    description ⇐ "encode: encode all the letters"
    Test ⇐ {𝕊 ·: "swxtj npvyk lruol iejdc blaxk swxmh qzglf" assert.ShouldEqual 17‿33 Encode "The quick brown fox jumps over the lazy dog."}
  }
  {
    description ⇐ "encode: encode with a not coprime to m"
    Test ⇐ {𝕊 ·: 6‿17 Encode assert._shouldFailWith_ "a and m must be coprime." "This is a test."}
  }
  {
    description ⇐ "decode: decode exercism"
    Test ⇐ {𝕊 ·: "exercism" assert.ShouldEqual 3‿7 Decode "tytgn fjr"}
  }
  {
    description ⇐ "decode: decode a sentence"
    Test ⇐ {𝕊 ·: "anobstacleisoftenasteppingstone" assert.ShouldEqual 19‿16 Decode "qdwju nqcro muwhn odqun oppmd aunwd o"}
  }
  {
    description ⇐ "decode: decode numbers"
    Test ⇐ {𝕊 ·: "testing123testing" assert.ShouldEqual 25‿7 Decode "odpoz ub123 odpoz ub"}
  }
  {
    description ⇐ "decode: decode all the letters"
    Test ⇐ {𝕊 ·: "thequickbrownfoxjumpsoverthelazydog" assert.ShouldEqual 17‿33 Decode "swxtj npvyk lruol iejdc blaxk swxmh qzglf"}
  }
  {
    description ⇐ "decode: decode with no spaces in input"
    Test ⇐ {𝕊 ·: "thequickbrownfoxjumpsoverthelazydog" assert.ShouldEqual 17‿33 Decode "swxtjnpvyklruoliejdcblaxkswxmhqzglf"}
  }
  {
    description ⇐ "decode: decode with too many spaces"
    Test ⇐ {𝕊 ·: "jollygreengiant" assert.ShouldEqual 15‿16 Decode "vszzm    cly   yd cg    qdp"}
  }
  {
    description ⇐ "decode: decode with a not coprime to m"
    Test ⇐ {𝕊 ·: 13‿5 Decode assert._shouldFailWith_ "a and m must be coprime." "Test"}
  }
⟩
