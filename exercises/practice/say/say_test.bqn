⟨Say⟩ ← •Import "say.bqn"

"zero"                                              ! "zero" ≡ Say 0
"one"                                               ! "one" ≡ Say 1
"fourteen"                                          ! "fourteen" ≡ Say 14
"twenty"                                            ! "twenty" ≡ Say 20
"twenty-two"                                        ! "twenty-two" ≡ Say 22
"thirty"                                            ! "thirty" ≡ Say 30
"ninety-nine"                                       ! "ninety-nine" ≡ Say 99
"one hundred"                                       ! "one hundred" ≡ Say 100
"one hundred twenty-three"                          ! "one hundred twenty-three" ≡ Say 123
"two hundred"                                       ! "two hundred" ≡ Say 200
"nine hundred ninety-nine"                          ! "nine hundred ninety-nine" ≡ Say 999
"one thousand"                                      ! "one thousand" ≡ Say 1000
"one thousand two hundred thirty-four"              ! "one thousand two hundred thirty-four" ≡ Say 1234
"one million"                                       ! "one million" ≡ Say 1000000
"one million two thousand three hundred forty-five" ! "one million two thousand three hundred forty-five" ≡ Say 1002345
"one billion"                                       ! "one billion" ≡ Say 1000000000
"a big number"                                      ! "nine hundred eighty-seven billion six hundred fifty-four million three hundred twenty-one thousand one hundred twenty-three" ≡ Say 987654321123
"numbers below zero are out of range"               ! 0∘Say⎊1 ¯1
"numbers above 999,999,999,999 are out of range"    ! 0∘Say⎊1 1000000000000

•Out "All tests passed"
