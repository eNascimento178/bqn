⟨Sum⟩ ← •Import "sum_of_multiples.bqn"

"no multiples within limit"                                                 ! 0 ≡ 3‿5 Sum 1
"one factor has multiples within limit"                                     ! 3 ≡ 3‿5 Sum 4
"more than one multiple within limit"                                       ! 9 ≡ ⟨3⟩ Sum 7
"more than one factor with multiples within limit"                          ! 23 ≡ 3‿5 Sum 10
"each multiple is only counted once"                                        ! 2318 ≡ 3‿5 Sum 100
"a much larger limit"                                                       ! 233168 ≡ 3‿5 Sum 1000
"three factors"                                                             ! 51 ≡ 7‿13‿17 Sum 20
"factors not relatively prime"                                              ! 30 ≡ 4‿6 Sum 15
"some pairs of factors relatively prime and some not"                       ! 4419 ≡ 5‿6‿8 Sum 150
"one factor is a multiple of another"                                       ! 275 ≡ 5‿25 Sum 51
"much larger factors"                                                       ! 2203160 ≡ 43‿47 Sum 10000
"all numbers are multiples of 1"                                            ! 4950 ≡ ⟨1⟩ Sum 100
"no factors means an empty sum"                                             ! 0 ≡ ⟨⟩ Sum 10000
"the only multiple of 0 is 0"                                               ! 0 ≡ ⟨0⟩ Sum 1
"the factor 0 does not affect the sum of multiples of other factors"        ! 3 ≡ 3‿0 Sum 4
"solutions using include-exclude must extend to cardinality greater than 3" ! 39614537 ≡ 2‿3‿5‿7‿11 Sum 10000

•Out "All tests passed"
