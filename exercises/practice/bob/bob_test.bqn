⟨Response⟩ ← •Import "bob.bqn"

"stating something"                   ! "Whatever." ≡ Response "Tom-ay-to, tom-aaaah-to."
"shouting"                            ! "Whoa, chill out!" ≡ Response "WATCH OUT!"
"shouting gibberish"                  ! "Whoa, chill out!" ≡ Response "FCECDFCAAB"
"asking a question"                   ! "Sure." ≡ Response "Does this cryogenic chamber make me look fat?"
"asking a numeric question"           ! "Sure." ≡ Response "You are, what, like 15?"
"asking gibberish"                    ! "Sure." ≡ Response "fffbbcbeab?"
"talking forcefully"                  ! "Whatever." ≡ Response "Hi there!"
"using acronyms in regular speech"    ! "Whatever." ≡ Response "It's OK if you don't want to go work for NASA."
"forceful question"                   ! "Calm down, I know what I'm doing!" ≡ Response "WHAT'S GOING ON?"
"shouting numbers"                    ! "Whoa, chill out!" ≡ Response "1, 2, 3 GO!"
"no letters"                          ! "Whatever." ≡ Response "1, 2, 3"
"question with no letters"            ! "Sure." ≡ Response "4?"
"shouting with special characters"    ! "Whoa, chill out!" ≡ Response "ZOMG THE %^*@#$(*^ ZOMBIES ARE COMING!!11!!1!"
"shouting with no exclamation mark"   ! "Whoa, chill out!" ≡ Response "I HATE THE DENTIST"
"statement containing question mark"  ! "Whatever." ≡ Response "Ending with ? means a question."
"non-letters with question"           ! "Sure." ≡ Response ":) ?"
"prattling on"                        ! "Sure." ≡ Response "Wait! Hang on. Are you going to be OK?"
"silence"                             ! "Fine. Be that way!" ≡ Response ""
"prolonged silence"                   ! "Fine. Be that way!" ≡ Response "          "
"alternate silence"                   ! "Fine. Be that way!" ≡ Response (@+9‿9‿9‿9‿9‿9‿9‿9‿9‿9)
"starting with whitespace"            ! "Whatever." ≡ Response "         hmmmmmmm..."
"ending with whitespace"              ! "Sure." ≡ Response "Okay if like my  spacebar  quite a bit?   "
"other whitespace"                    ! "Fine. Be that way!" ≡ Response ((@+10‿13)∾" "∾(@+⟨9⟩))
"non-question ending with whitespace" ! "Whatever." ≡ Response "This is a statement ending with whitespace      "
"multiple line question"              ! "Sure." ≡ Response ((@+⟨10⟩)∾"Does this cryogenic chamber make"∾(@+⟨10⟩)∾" me look fat?")

•Out "All tests passed"
