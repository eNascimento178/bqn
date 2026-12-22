⟨Encode, Decode⟩ ← •Import "rail_fence_cipher.bqn"

"encode: encode with two rails"            ! "XXXXXXXXXOOOOOOOOO" ≡ "XOXOXOXOXOXOXOXOXO" Encode 2
"encode: encode with three rails"          ! "WECRLTEERDSOEEFEAOCAIVDEN" ≡ "WEAREDISCOVEREDFLEEATONCE" Encode 3
"encode: encode with ending in the middle" ! "ESXIEECSR" ≡ "EXERCISES" Encode 4
"decode: decode with three rails"          ! "THEDEVILISINTHEDETAILS" ≡ "TEITELHDVLSNHDTISEIIEA" Decode 3
"decode: decode with five rails"           ! "EXERCISMISAWESOME" ≡ "EIEXMSMESAORIWSCE" Decode 5
"decode: decode with six rails"            ! "112358132134558914423337761098715972584418167651094617711286" ≡ "133714114238148966225439541018335470986172518171757571896261" Decode 6

•Out "All tests passed"
