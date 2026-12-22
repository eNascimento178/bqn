⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Encode, Decode⟩ ← •Import "rail_fence_cipher.bqn"

suite ⇐ ⟨
  {
    description ⇐ "encode: encode with two rails"
    Test ⇐ {𝕊 ·: "XXXXXXXXXOOOOOOOOO" assert.ShouldEqual "XOXOXOXOXOXOXOXOXO" Encode 2}
  }
  {
    description ⇐ "encode: encode with three rails"
    Test ⇐ {𝕊 ·: "WECRLTEERDSOEEFEAOCAIVDEN" assert.ShouldEqual "WEAREDISCOVEREDFLEEATONCE" Encode 3}
  }
  {
    description ⇐ "encode: encode with ending in the middle"
    Test ⇐ {𝕊 ·: "ESXIEECSR" assert.ShouldEqual "EXERCISES" Encode 4}
  }
  {
    description ⇐ "decode: decode with three rails"
    Test ⇐ {𝕊 ·: "THEDEVILISINTHEDETAILS" assert.ShouldEqual "TEITELHDVLSNHDTISEIIEA" Decode 3}
  }
  {
    description ⇐ "decode: decode with five rails"
    Test ⇐ {𝕊 ·: "EXERCISMISAWESOME" assert.ShouldEqual "EIEXMSMESAORIWSCE" Decode 5}
  }
  {
    description ⇐ "decode: decode with six rails"
    Test ⇐ {𝕊 ·: "112358132134558914423337761098715972584418167651094617711286" assert.ShouldEqual "133714114238148966225439541018335470986172518171757571896261" Decode 6}
  }
⟩
