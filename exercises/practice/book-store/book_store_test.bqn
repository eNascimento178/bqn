⟨Total⟩ ← •Import "book_store.bqn"

"Only a single book"                                                                                          ! 800 ≡ Total ⟨1⟩
"Two of the same book"                                                                                        ! 1600 ≡ Total 2‿2
"Empty basket"                                                                                                ! 0 ≡ Total ⟨⟩
"Two different books"                                                                                         ! 1520 ≡ Total 1‿2
"Three different books"                                                                                       ! 2160 ≡ Total 1‿2‿3
"Four different books"                                                                                        ! 2560 ≡ Total 1‿2‿3‿4
"Five different books"                                                                                        ! 3000 ≡ Total 1‿2‿3‿4‿5
"Two groups of four is cheaper than group of five plus group of three"                                        ! 5120 ≡ Total 1‿1‿2‿2‿3‿3‿4‿5
"Two groups of four is cheaper than groups of five and three"                                                 ! 5120 ≡ Total 1‿1‿2‿3‿4‿4‿5‿5
"Group of four plus group of two is cheaper than two groups of three"                                         ! 4080 ≡ Total 1‿1‿2‿2‿3‿4
"Two each of first four books and one copy each of rest"                                                      ! 5560 ≡ Total 1‿1‿2‿2‿3‿3‿4‿4‿5
"Two copies of each book"                                                                                     ! 6000 ≡ Total 1‿1‿2‿2‿3‿3‿4‿4‿5‿5
"Three copies of first book and two each of remaining"                                                        ! 6800 ≡ Total 1‿1‿2‿2‿3‿3‿4‿4‿5‿5‿1
"Three each of first two books and two each of remaining books"                                               ! 7520 ≡ Total 1‿1‿2‿2‿3‿3‿4‿4‿5‿5‿1‿2
"Four groups of four are cheaper than two groups each of five and three"                                      ! 10240 ≡ Total 1‿1‿2‿2‿3‿3‿4‿5‿1‿1‿2‿2‿3‿3‿4‿5
"Check that groups of four are created properly even when there are more groups of three than groups of five" ! 14560 ≡ Total 1‿1‿1‿1‿1‿1‿2‿2‿2‿2‿2‿2‿3‿3‿3‿3‿3‿3‿4‿4‿5‿5
"One group of one and four is cheaper than one group of two and three"                                        ! 3360 ≡ Total 1‿1‿2‿3‿4
"One group of one and two plus three groups of four is cheaper than one group of each size"                   ! 10000 ≡ Total 1‿2‿2‿3‿3‿3‿4‿4‿4‿4‿5‿5‿5‿5‿5

•Out "All tests passed"
