⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Encode, Decode⟩ ← •Import "run_length_encoding.bqn"

suite ⇐ ⟨
  {
    description ⇐ "encode: empty string"
    Test ⇐ {𝕊 ·: "" assert.ShouldEqual Encode ""}
  }
  {
    description ⇐ "encode: single characters only are encoded without count"
    Test ⇐ {𝕊 ·: "XYZ" assert.ShouldEqual Encode "XYZ"}
  }
  {
    description ⇐ "encode: string with no single characters"
    Test ⇐ {𝕊 ·: "2A3B4C" assert.ShouldEqual Encode "AABBBCCCC"}
  }
  {
    description ⇐ "encode: single characters mixed with repeated characters"
    Test ⇐ {𝕊 ·: "12WB12W3B24WB" assert.ShouldEqual Encode "WWWWWWWWWWWWBWWWWWWWWWWWWBBBWWWWWWWWWWWWWWWWWWWWWWWWB"}
  }
  {
    description ⇐ "encode: multiple whitespace mixed in string"
    Test ⇐ {𝕊 ·: "2 hs2q q2w2 " assert.ShouldEqual Encode "  hsqq qww  "}
  }
  {
    description ⇐ "encode: lowercase characters"
    Test ⇐ {𝕊 ·: "2a3b4c" assert.ShouldEqual Encode "aabbbcccc"}
  }
  {
    description ⇐ "decode: empty string"
    Test ⇐ {𝕊 ·: "" assert.ShouldEqual Decode ""}
  }
  {
    description ⇐ "decode: single characters only"
    Test ⇐ {𝕊 ·: "XYZ" assert.ShouldEqual Decode "XYZ"}
  }
  {
    description ⇐ "decode: string with no single characters"
    Test ⇐ {𝕊 ·: "AABBBCCCC" assert.ShouldEqual Decode "2A3B4C"}
  }
  {
    description ⇐ "decode: single characters with repeated characters"
    Test ⇐ {𝕊 ·: "WWWWWWWWWWWWBWWWWWWWWWWWWBBBWWWWWWWWWWWWWWWWWWWWWWWWB" assert.ShouldEqual Decode "12WB12W3B24WB"}
  }
  {
    description ⇐ "decode: multiple whitespace mixed in string"
    Test ⇐ {𝕊 ·: "  hsqq qww  " assert.ShouldEqual Decode "2 hs2q q2w2 "}
  }
  {
    description ⇐ "decode: lowercase string"
    Test ⇐ {𝕊 ·: "aabbbcccc" assert.ShouldEqual Decode "2a3b4c"}
  }
  {
    description ⇐ "consistency: encode followed by decode gives original string"
    Test ⇐ {𝕊 ·: "zzz ZZ  zZ" assert.ShouldEqual Decode Encode "zzz ZZ  zZ"}
  }
⟩
