⟨Empty, Contains, Subset, Disjoint, Equal, Add, Intersection, Difference, Union⟩ ← •Import "custom_set.bqn"

"empty: sets with no elements are empty"                                                           ! 1 ≡ Empty ⟨⟩
"empty: sets with elements are not empty"                                                          ! 0 ≡ Empty ⟨1⟩
"contains: nothing is contained in an empty set"                                                   ! 0 ≡ ⟨⟩ Contains 1
"contains: when the element is in the set"                                                         ! 1 ≡ 1‿2‿3 Contains 1
"contains: when the element is not in the set"                                                     ! 0 ≡ 1‿2‿3 Contains 4
"subset: empty set is a subset of another empty set"                                               ! 1 ≡ ⟨⟩ Subset ⟨⟩
"subset: empty set is a subset of non-empty set"                                                   ! 1 ≡ ⟨⟩ Subset ⟨1⟩
"subset: non-empty set is not a subset of empty set"                                               ! 0 ≡ ⟨1⟩ Subset ⟨⟩
"subset: set is a subset of set with exact same elements"                                          ! 1 ≡ 1‿2‿3 Subset 1‿2‿3
"subset: set is a subset of larger set with same elements"                                         ! 1 ≡ 1‿2‿3 Subset 4‿1‿2‿3
"subset: set is not a subset of set that does not contain its elements"                            ! 0 ≡ 1‿2‿3 Subset 4‿1‿3
"disjoint: the empty set is disjoint with itself"                                                  ! 1 ≡ ⟨⟩ Disjoint ⟨⟩
"disjoint: empty set is disjoint with non-empty set"                                               ! 1 ≡ ⟨⟩ Disjoint ⟨1⟩
"disjoint: non-empty set is disjoint with empty set"                                               ! 1 ≡ ⟨1⟩ Disjoint ⟨⟩
"disjoint: sets are not disjoint if they share an element"                                         ! 0 ≡ 1‿2 Disjoint 2‿3
"disjoint: sets are disjoint if they share no elements"                                            ! 1 ≡ 1‿2 Disjoint 3‿4
"equal: empty sets are equal"                                                                      ! 1 ≡ ⟨⟩ Equal ⟨⟩
"equal: empty set is not equal to non-empty set"                                                   ! 0 ≡ ⟨⟩ Equal 1‿2‿3
"equal: non-empty set is not equal to empty set"                                                   ! 0 ≡ 1‿2‿3 Equal ⟨⟩
"equal: sets with the same elements are equal"                                                     ! 1 ≡ 1‿2 Equal 2‿1
"equal: sets with different elements are not equal"                                                ! 0 ≡ 1‿2‿3 Equal 1‿2‿4
"equal: set is not equal to larger set with same elements"                                         ! 0 ≡ 1‿2‿3 Equal 1‿2‿3‿4
"equal: set is equal to a set constructed from an array with duplicates"                           ! 1 ≡ ⟨1⟩ Equal 1‿1
"add: add to empty set"                                                                            ! ⟨3⟩ ≡ ∧ ⟨⟩ Add 3
"add: add to non-empty set"                                                                        ! 1‿2‿3‿4 ≡ ∧ 1‿2‿4 Add 3
"add: adding an existing element does not change the set"                                          ! 1‿2‿3 ≡ ∧ 1‿2‿3 Add 3
"intersection: intersection of two empty sets is an empty set"                                     ! ⟨⟩ ≡ ∧ ⟨⟩ Intersection ⟨⟩
"intersection: intersection of an empty set and non-empty set is an empty set"                     ! ⟨⟩ ≡ ∧ ⟨⟩ Intersection 3‿2‿5
"intersection: intersection of a non-empty set and an empty set is an empty set"                   ! ⟨⟩ ≡ ∧ 1‿2‿3‿4 Intersection ⟨⟩
"intersection: intersection of two sets with no shared elements is an empty set"                   ! ⟨⟩ ≡ ∧ 1‿2‿3 Intersection 4‿5‿6
"intersection: intersection of two sets with shared elements is a set of the shared elements"      ! 2‿3 ≡ ∧ 1‿2‿3‿4 Intersection 3‿2‿5
"difference: difference of two empty sets is an empty set"                                         ! ⟨⟩ ≡ ∧ ⟨⟩ Difference ⟨⟩
"difference: difference of empty set and non-empty set is an empty set"                            ! ⟨⟩ ≡ ∧ ⟨⟩ Difference 3‿2‿5
"difference: difference of a non-empty set and an empty set is the non-empty set"                  ! 1‿2‿3‿4 ≡ ∧ 1‿2‿3‿4 Difference ⟨⟩
"difference: difference of two non-empty sets is a set of elements that are only in the first set" ! 1‿3 ≡ ∧ 3‿2‿1 Difference 2‿4
"difference: difference removes all duplicates in the first set"                                   ! ⟨⟩ ≡ ∧ 1‿1 Difference ⟨1⟩
"union: union of empty sets is an empty set"                                                       ! ⟨⟩ ≡ ∧ ⟨⟩ Union ⟨⟩
"union: union of an empty set and non-empty set is the non-empty set"                              ! ⟨2⟩ ≡ ∧ ⟨⟩ Union ⟨2⟩
"union: union of a non-empty set and empty set is the non-empty set"                               ! 1‿3 ≡ ∧ 1‿3 Union ⟨⟩
"union: union of non-empty sets contains all unique elements"                                      ! 1‿2‿3 ≡ ∧ 1‿3 Union 2‿3

•Out "All tests passed"
