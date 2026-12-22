⟨Key, Encode, Decode⟩ ← •Import "simple_cipher.bqn"

"encode: Can encode"                                                                                                                                      ! {k ← Key 𝕩 ⋄ (10↑k)≡k Encode "aaaaaaaaaa"} @
"decode: Can decode"                                                                                                                                      ! {k ← Key 𝕩 ⋄ "aaaaaaaaaa"≡k Decode 10↑k} @
"decode: Is reversible. I.e., if you apply decode in a encoded result, you must see the same plaintext encode parameter as a result of the decode method" ! {k ← Key 𝕩 ⋄ "abcdefghij"≡k Decode k Encode "abcdefghij"} @
"key: Key is made only of lowercase letters"                                                                                                              ! {(10≤≠𝕩)∧∧´𝕩∊'a'+↕26} Key @
"encode: Can encode"                                                                                                                                      ! "abcdefghij" ≡ "abcdefghij" Encode "aaaaaaaaaa"
"decode: Can decode"                                                                                                                                      ! "aaaaaaaaaa" ≡ "abcdefghij" Decode "abcdefghij"
"decode: Is reversible. I.e., if you apply decode in a encoded result, you must see the same plaintext encode parameter as a result of the decode method" ! "abcdefghij" ≡ "abcdefghij" Decode "abcdefghij" Encode "abcdefghij"
"encode: Can double shift encode"                                                                                                                         ! "qayaeaagaciai" ≡ "iamapandabear" Encode "iamapandabear"
"encode: Can wrap on encode"                                                                                                                              ! "zabcdefghi" ≡ "abcdefghij" Encode "zzzzzzzzzz"
"decode: Can wrap on decode"                                                                                                                              ! "zzzzzzzzzz" ≡ "abcdefghij" Decode "zabcdefghi"
"encode: Can encode messages longer than the key"                                                                                                         ! "iboaqcnecbfcr" ≡ "abc" Encode "iamapandabear"
"decode: Can decode messages longer than the key"                                                                                                         ! "iamapandabear" ≡ "abc" Decode "iboaqcnecbfcr"

•Out "All tests passed"
