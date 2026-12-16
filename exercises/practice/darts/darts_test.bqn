⟨Score⟩ ← •Import "darts.bqn"

"Missed target"                                            ! 0 ≡ ¯9 Score 9
"On the outer circle"                                      ! 1 ≡ 0 Score 10
"On the middle circle"                                     ! 5 ≡ ¯5 Score 0
"On the inner circle"                                      ! 10 ≡ 0 Score ¯1
"Exactly on center"                                        ! 10 ≡ 0 Score 0
"Near the center"                                          ! 10 ≡ ¯0.1 Score ¯0.1
"Just within the inner circle"                             ! 10 ≡ 0.7 Score 0.7
"Just outside the inner circle"                            ! 5 ≡ 0.8 Score ¯0.8
"Just within the middle circle"                            ! 5 ≡ ¯3.5 Score 3.5
"Just outside the middle circle"                           ! 1 ≡ ¯3.6 Score ¯3.6
"Just within the outer circle"                             ! 1 ≡ ¯7 Score 7
"Just outside the outer circle"                            ! 0 ≡ 7.1 Score ¯7.1
"Asymmetric position between the inner and middle circles" ! 5 ≡ 0.5 Score ¯4

•Out "All tests passed"
