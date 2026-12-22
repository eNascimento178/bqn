⟨Rotate⟩ ← •Import "rotational_cipher.bqn"

"rotate a by 0, same output as input"      ! "a" ≡ "a" Rotate 0
"rotate a by 1"                            ! "b" ≡ "a" Rotate 1
"rotate a by 26, same output as input"     ! "a" ≡ "a" Rotate 26
"rotate m by 13"                           ! "z" ≡ "m" Rotate 13
"rotate n by 13 with wrap around alphabet" ! "a" ≡ "n" Rotate 13
"rotate capital letters"                   ! "TRL" ≡ "OMG" Rotate 5
"rotate spaces"                            ! "T R L" ≡ "O M G" Rotate 5
"rotate numbers"                           ! "Xiwxmrk 1 2 3 xiwxmrk" ≡ "Testing 1 2 3 testing" Rotate 4
"rotate punctuation"                       ! "Gzo'n zvo, Bmviyhv!" ≡ "Let's eat, Grandma!" Rotate 21
"rotate all letters"                       ! "Gur dhvpx oebja sbk whzcf bire gur ynml qbt." ≡ "The quick brown fox jumps over the lazy dog." Rotate 13

•Out "All tests passed"
