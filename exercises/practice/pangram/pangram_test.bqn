⟨Is_pangram⟩ ← •Import "pangram.bqn"

"empty sentence"                                            ! 0 ≡ Is_pangram ""
"perfect lower case"                                        ! 1 ≡ Is_pangram "abcdefghijklmnopqrstuvwxyz"
"only lower case"                                           ! 1 ≡ Is_pangram "the quick brown fox jumps over the lazy dog"
"missing the letter 'x'"                                    ! 0 ≡ Is_pangram "a quick movement of the enemy will jeopardize five gunboats"
"missing the letter 'h'"                                    ! 0 ≡ Is_pangram "five boxing wizards jump quickly at it"
"with underscores"                                          ! 1 ≡ Is_pangram "the_quick_brown_fox_jumps_over_the_lazy_dog"
"with numbers"                                              ! 1 ≡ Is_pangram "the 1 quick brown fox jumps over the 2 lazy dogs"
"missing letters replaced by numbers"                       ! 0 ≡ Is_pangram "7h3 qu1ck brown fox jumps ov3r 7h3 lazy dog"
"mixed case and punctuation"                                ! 1 ≡ Is_pangram """Five quacking Zephyrs jolt my wax bed."""
"a-m and A-M are 26 different characters but not a pangram" ! 0 ≡ Is_pangram "abcdefghijklm ABCDEFGHIJKLM"

•Out "All tests passed"
