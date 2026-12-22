⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Encode, Decode⟩ ← •Import "atbash_cipher.bqn"

suite ⇐ ⟨
  {
    description ⇐ "encode: encode yes"
    Test ⇐ {𝕊 ·: "bvh" assert.ShouldEqual Encode "yes"}
  }
  {
    description ⇐ "encode: encode no"
    Test ⇐ {𝕊 ·: "ml" assert.ShouldEqual Encode "no"}
  }
  {
    description ⇐ "encode: encode OMG"
    Test ⇐ {𝕊 ·: "lnt" assert.ShouldEqual Encode "OMG"}
  }
  {
    description ⇐ "encode: encode spaces"
    Test ⇐ {𝕊 ·: "lnt" assert.ShouldEqual Encode "O M G"}
  }
  {
    description ⇐ "encode: encode mindblowingly"
    Test ⇐ {𝕊 ·: "nrmwy oldrm tob" assert.ShouldEqual Encode "mindblowingly"}
  }
  {
    description ⇐ "encode: encode numbers"
    Test ⇐ {𝕊 ·: "gvhgr mt123 gvhgr mt" assert.ShouldEqual Encode "Testing,1 2 3, testing."}
  }
  {
    description ⇐ "encode: encode deep thought"
    Test ⇐ {𝕊 ·: "gifgs rhurx grlm" assert.ShouldEqual Encode "Truth is fiction."}
  }
  {
    description ⇐ "encode: encode all the letters"
    Test ⇐ {𝕊 ·: "gsvjf rxpyi ldmul cqfnk hlevi gsvoz abwlt" assert.ShouldEqual Encode "The quick brown fox jumps over the lazy dog."}
  }
  {
    description ⇐ "decode: decode exercism"
    Test ⇐ {𝕊 ·: "exercism" assert.ShouldEqual Decode "vcvix rhn"}
  }
  {
    description ⇐ "decode: decode a sentence"
    Test ⇐ {𝕊 ·: "anobstacleisoftenasteppingstone" assert.ShouldEqual Decode "zmlyh gzxov rhlug vmzhg vkkrm thglm v"}
  }
  {
    description ⇐ "decode: decode numbers"
    Test ⇐ {𝕊 ·: "testing123testing" assert.ShouldEqual Decode "gvhgr mt123 gvhgr mt"}
  }
  {
    description ⇐ "decode: decode all the letters"
    Test ⇐ {𝕊 ·: "thequickbrownfoxjumpsoverthelazydog" assert.ShouldEqual Decode "gsvjf rxpyi ldmul cqfnk hlevi gsvoz abwlt"}
  }
  {
    description ⇐ "decode: decode with too many spaces"
    Test ⇐ {𝕊 ·: "exercism" assert.ShouldEqual Decode "vc vix    r hn"}
  }
  {
    description ⇐ "decode: decode with no spaces"
    Test ⇐ {𝕊 ·: "anobstacleisoftenasteppingstone" assert.ShouldEqual Decode "zmlyhgzxovrhlugvmzhgvkkrmthglmv"}
  }
⟩
