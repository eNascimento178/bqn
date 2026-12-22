⟨Roll, Score⟩ ← •Import "bowling.bqn"

"should be able to score a game with all zeros"                                                               ! 0 ≡ Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0
"should be able to score a game with no strikes or spares"                                                    ! 90 ≡ Score 3‿6‿3‿6‿3‿6‿3‿6‿3‿6‿3‿6‿3‿6‿3‿6‿3‿6‿3‿6
"a spare followed by zeros is worth ten points"                                                               ! 10 ≡ Score 6‿4‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0
"points scored in the roll after a spare are counted twice"                                                   ! 16 ≡ Score 6‿4‿3‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0
"consecutive spares each get a one roll bonus"                                                                ! 31 ≡ Score 5‿5‿3‿7‿4‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0
"a spare in the last frame gets a one roll bonus that is counted once"                                        ! 17 ≡ Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿7‿3‿7
"a strike earns ten points in a frame with a single roll"                                                     ! 10 ≡ Score 10‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0
"points scored in the two rolls after a strike are counted twice as a bonus"                                  ! 26 ≡ Score 10‿5‿3‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0
"consecutive strikes each get the two roll bonus"                                                             ! 81 ≡ Score 10‿10‿10‿5‿3‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0
"a strike in the last frame gets a two roll bonus that is counted once"                                       ! 18 ≡ Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿7‿1
"rolling a spare with the two roll bonus does not get a bonus roll"                                           ! 20 ≡ Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿7‿3
"strikes with the two roll bonus do not get bonus rolls"                                                      ! 30 ≡ Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿10‿10
"last two strikes followed by only last bonus with non strike points"                                         ! 31 ≡ Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿10‿0‿1
"a strike with the one roll bonus after a spare in the last frame does not get a bonus"                       ! 20 ≡ Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿7‿3‿10
"all strikes is a perfect game"                                                                               ! 300 ≡ Score 10‿10‿10‿10‿10‿10‿10‿10‿10‿10‿10‿10
"rolls cannot score negative points"                                                                          ! ⟨⟩ 0∘Roll⎊1 ¯1
"a roll cannot score more than 10 points"                                                                     ! ⟨⟩ 0∘Roll⎊1 11
"two rolls in a frame cannot score more than 10 points"                                                       ! ⟨5⟩ 0∘Roll⎊1 6
"bonus roll after a strike in the last frame cannot score more than 10 points"                                ! 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10 0∘Roll⎊1 11
"two bonus rolls after a strike in the last frame cannot score more than 10 points"                           ! 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿5 0∘Roll⎊1 6
"two bonus rolls after a strike in the last frame can score more than 10 points if one is a strike"           ! 26 ≡ Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿10‿6
"the second bonus rolls after a strike in the last frame cannot be a strike if the first one is not a strike" ! 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿6 0∘Roll⎊1 10
"second bonus roll after a strike in the last frame cannot score more than 10 points"                         ! 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿10 0∘Roll⎊1 11
"an unstarted game cannot be scored"                                                                          ! 0∘Score⎊1 ⟨⟩
"an incomplete game cannot be scored"                                                                         ! 0∘Score⎊1 0‿0
"cannot roll if game already has ten frames"                                                                  ! 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0 0∘Roll⎊1 0
"bonus rolls for a strike in the last frame must be rolled before score can be calculated"                    ! 0∘Score⎊1 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10
"both bonus rolls for a strike in the last frame must be rolled before score can be calculated"               ! 0∘Score⎊1 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿10
"bonus roll for a spare in the last frame must be rolled before score can be calculated"                      ! 0∘Score⎊1 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿7‿3
"cannot roll after bonus roll for spare"                                                                      ! 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿7‿3‿2 0∘Roll⎊1 2
"cannot roll after bonus rolls for strike"                                                                    ! 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿3‿2 0∘Roll⎊1 2

•Out "All tests passed"
