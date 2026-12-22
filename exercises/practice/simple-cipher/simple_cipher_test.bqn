⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Key, Encode, Decode⟩ ← •Import "simple_cipher.bqn"

suite ⇐ ⟨
  {
    description ⇐ "encode: Can encode"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual {k ← Key 𝕩 ⋄ (10↑k)≡k Encode "aaaaaaaaaa"} @}
  }
  {
    description ⇐ "decode: Can decode"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual {k ← Key 𝕩 ⋄ "aaaaaaaaaa"≡k Decode 10↑k} @}
  }
  {
    description ⇐ "decode: Is reversible. I.e., if you apply decode in a encoded result, you must see the same plaintext encode parameter as a result of the decode method"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual {k ← Key 𝕩 ⋄ "abcdefghij"≡k Decode k Encode "abcdefghij"} @}
  }
  {
    description ⇐ "key: Key is made only of lowercase letters"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual {(10≤≠𝕩)∧∧´𝕩∊'a'+↕26} Key @}
  }
  {
    description ⇐ "encode: Can encode"
    Test ⇐ {𝕊 ·: "abcdefghij" assert.ShouldEqual "abcdefghij" Encode "aaaaaaaaaa"}
  }
  {
    description ⇐ "decode: Can decode"
    Test ⇐ {𝕊 ·: "aaaaaaaaaa" assert.ShouldEqual "abcdefghij" Decode "abcdefghij"}
  }
  {
    description ⇐ "decode: Is reversible. I.e., if you apply decode in a encoded result, you must see the same plaintext encode parameter as a result of the decode method"
    Test ⇐ {𝕊 ·: "abcdefghij" assert.ShouldEqual "abcdefghij" Decode "abcdefghij" Encode "abcdefghij"}
  }
  {
    description ⇐ "encode: Can double shift encode"
    Test ⇐ {𝕊 ·: "qayaeaagaciai" assert.ShouldEqual "iamapandabear" Encode "iamapandabear"}
  }
  {
    description ⇐ "encode: Can wrap on encode"
    Test ⇐ {𝕊 ·: "zabcdefghi" assert.ShouldEqual "abcdefghij" Encode "zzzzzzzzzz"}
  }
  {
    description ⇐ "decode: Can wrap on decode"
    Test ⇐ {𝕊 ·: "zzzzzzzzzz" assert.ShouldEqual "abcdefghij" Decode "zabcdefghi"}
  }
  {
    description ⇐ "encode: Can encode messages longer than the key"
    Test ⇐ {𝕊 ·: "iboaqcnecbfcr" assert.ShouldEqual "abc" Encode "iamapandabear"}
  }
  {
    description ⇐ "decode: Can decode messages longer than the key"
    Test ⇐ {𝕊 ·: "iamapandabear" assert.ShouldEqual "abc" Decode "iboaqcnecbfcr"}
  }
⟩
