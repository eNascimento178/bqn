⟨_keep, _discard⟩ ← •Import "strain.bqn"

"keep: keep on empty list returns empty list"       ! ⟨⟩ ≡ {1⊣𝕩} _keep ⟨⟩
"keep: keeps everything"                            ! 1‿3‿5 ≡ {1⊣𝕩} _keep 1‿3‿5
"keep: keeps nothing"                               ! ⟨⟩ ≡ {0⊣𝕩} _keep 1‿3‿5
"keep: keeps first and last"                        ! 1‿3 ≡ {1=2|𝕩} _keep 1‿2‿3
"keep: keeps neither first nor last"                ! ⟨2⟩ ≡ {0=2|𝕩} _keep 1‿2‿3
"keep: keeps strings"                               ! ⟨"zebra", "zombies", "zealot"⟩ ≡ {'z'=⊑𝕩} _keep ⟨"apple", "zebra", "banana", "zombies", "cherimoya", "zealot"⟩
"keep: keeps lists"                                 ! ⟨5‿5‿5, 5‿1‿2, 1‿5‿2, 1‿2‿5⟩ ≡ {∨´5=𝕩} _keep ⟨1‿2‿3, 5‿5‿5, 5‿1‿2, 2‿1‿2, 1‿5‿2, 2‿2‿1, 1‿2‿5⟩
"discard: discard on empty list returns empty list" ! ⟨⟩ ≡ {1⊣𝕩} _discard ⟨⟩
"discard: discards everything"                      ! ⟨⟩ ≡ {1⊣𝕩} _discard 1‿3‿5
"discard: discards nothing"                         ! 1‿3‿5 ≡ {0⊣𝕩} _discard 1‿3‿5
"discard: discards first and last"                  ! ⟨2⟩ ≡ {1=2|𝕩} _discard 1‿2‿3
"discard: discards neither first nor last"          ! 1‿3 ≡ {0=2|𝕩} _discard 1‿2‿3
"discard: discards strings"                         ! ⟨"apple", "banana", "cherimoya"⟩ ≡ {'z'=⊑𝕩} _discard ⟨"apple", "zebra", "banana", "zombies", "cherimoya", "zealot"⟩
"discard: discards lists"                           ! ⟨1‿2‿3, 2‿1‿2, 2‿2‿1⟩ ≡ {∨´5=𝕩} _discard ⟨1‿2‿3, 5‿5‿5, 5‿1‿2, 2‿1‿2, 1‿5‿2, 2‿2‿1, 1‿2‿5⟩

•Out "All tests passed"
