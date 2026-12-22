⟨Find_fewest_coins⟩ ← •Import "change.bqn"

"change for 1 cent"                                           ! ⟨1⟩ ≡ 1‿5‿10‿25 Find_fewest_coins 1
"single coin change"                                          ! ⟨25⟩ ≡ 1‿5‿10‿25‿100 Find_fewest_coins 25
"multiple coin change"                                        ! 5‿10 ≡ 1‿5‿10‿25‿100 Find_fewest_coins 15
"change with Lilliputian Coins"                               ! 4‿4‿15 ≡ 1‿4‿15‿20‿50 Find_fewest_coins 23
"change with Lower Elbonia Coins"                             ! 21‿21‿21 ≡ 1‿5‿10‿21‿25 Find_fewest_coins 63
"large target values"                                         ! 2‿2‿5‿20‿20‿50‿100‿100‿100‿100‿100‿100‿100‿100‿100 ≡ 1‿2‿5‿10‿20‿50‿100 Find_fewest_coins 999
"possible change without unit coins available"                ! 2‿2‿2‿5‿10 ≡ 2‿5‿10‿20‿50 Find_fewest_coins 21
"another possible change without unit coins available"        ! 4‿4‿4‿5‿5‿5 ≡ 4‿5 Find_fewest_coins 27
"a greedy approach is not optimal"                            ! 10‿10 ≡ 1‿10‿11 Find_fewest_coins 20
"no coins make 0 change"                                      ! ⟨⟩ ≡ 1‿5‿10‿21‿25 Find_fewest_coins 0
"error testing for change smaller than the smallest of coins" ! 5‿10 0∘Find_fewest_coins⎊1 3
"error if no combination can add up to target"                ! 5‿10 0∘Find_fewest_coins⎊1 94
"cannot find negative change values"                          ! 1‿2‿5 0∘Find_fewest_coins⎊1 ¯5

•Out "All tests passed"
