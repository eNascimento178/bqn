⟨Sublist⟩ ← •Import "sublist.bqn"

"empty lists"                                           ! "equal" ≡ ⟨⟩ Sublist ⟨⟩
"empty list within non empty list"                      ! "sublist" ≡ ⟨⟩ Sublist 1‿2‿3
"non empty list contains empty list"                    ! "superlist" ≡ 1‿2‿3 Sublist ⟨⟩
"list equals itself"                                    ! "equal" ≡ 1‿2‿3 Sublist 1‿2‿3
"different lists"                                       ! "unequal" ≡ 1‿2‿3 Sublist 2‿3‿4
"false start"                                           ! "sublist" ≡ 1‿2‿5 Sublist 0‿1‿2‿3‿1‿2‿5‿6
"consecutive"                                           ! "sublist" ≡ 1‿1‿2 Sublist 0‿1‿1‿1‿2‿1‿2
"sublist at start"                                      ! "sublist" ≡ 0‿1‿2 Sublist 0‿1‿2‿3‿4‿5
"sublist in middle"                                     ! "sublist" ≡ 2‿3‿4 Sublist 0‿1‿2‿3‿4‿5
"sublist at end"                                        ! "sublist" ≡ 3‿4‿5 Sublist 0‿1‿2‿3‿4‿5
"at start of superlist"                                 ! "superlist" ≡ 0‿1‿2‿3‿4‿5 Sublist 0‿1‿2
"in middle of superlist"                                ! "superlist" ≡ 0‿1‿2‿3‿4‿5 Sublist 2‿3
"at end of superlist"                                   ! "superlist" ≡ 0‿1‿2‿3‿4‿5 Sublist 3‿4‿5
"first list missing element from second list"           ! "unequal" ≡ 1‿3 Sublist 1‿2‿3
"second list missing element from first list"           ! "unequal" ≡ 1‿2‿3 Sublist 1‿3
"first list missing additional digits from second list" ! "unequal" ≡ 1‿2 Sublist 1‿22
"order matters to a list"                               ! "unequal" ≡ 1‿2‿3 Sublist 3‿2‿1
"same digits but different numbers"                     ! "unequal" ≡ 1‿0‿1 Sublist 10‿1

•Out "All tests passed"
