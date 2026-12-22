⟨Guess⟩ ← •Import "hangman.bqn"

"Initially 9 failures are allowed and no letters are guessed" ! ⟨"Ongoing", "____", 9⟩ ≡ "loot" Guess ""
"After 10 failures the game is over"                          ! ⟨"Lose", "____", 0⟩ ≡ "loot" Guess "abcdefghij"
"Losing with several correct guesses"                         ! ⟨"Lose", "_oot", 0⟩ ≡ "loot" Guess "toabcdefghij"
"Feeding a correct letter removes underscores"                ! ⟨"Ongoing", "___t", 9⟩ ≡ "loot" Guess "t"
"Feeding a correct letter twice counts as a failure"          ! ⟨"Ongoing", "___t", 8⟩ ≡ "loot" Guess "tt"
"Guessing a repeated letter reveals all instances"            ! ⟨"Ongoing", "_oot", 8⟩ ≡ "loot" Guess "tto"
"Getting all the letters right makes for a win"               ! ⟨"Win", "loot", 8⟩ ≡ "loot" Guess "ttol"
"Winning on the last guess is still a win"                    ! ⟨"Win", "loot", 0⟩ ≡ "loot" Guess "abcdefghitol"
"Guessing after a lose is error"                              ! "loot" 0∘Guess⎊1 "abcdefghijk"
"Guessing after a win is error"                               ! "loot" 0∘Guess⎊1 "toll"

•Out "All tests passed"
