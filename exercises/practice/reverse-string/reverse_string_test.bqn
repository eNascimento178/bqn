⟨Reverse⟩ ← •Import "reverse_string.bqn"

"an empty string"             ! "" ≡ Reverse ""
"a word"                      ! "tobor" ≡ Reverse "robot"
"a capitalized word"          ! "nemaR" ≡ Reverse "Ramen"
"a sentence with punctuation" ! "!yrgnuh m'I" ≡ Reverse "I'm hungry!"
"a palindrome"                ! "racecar" ≡ Reverse "racecar"
"an even-sized word"          ! "reward" ≡ Reverse "drawer"
"wide characters"             ! "猫子" ≡ Reverse "子猫"

•Out "All tests passed"
