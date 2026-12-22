⟨Create, Can_attack⟩ ← •Import "queen_attack.bqn"

"create: queen with a valid position"                                                                                ! 2‿2 ≡ Create 2‿2
"create: queen must have positive row"                                                                               ! 0∘Create⎊1 ¯2‿2
"create: queen must have row on board"                                                                               ! 0∘Create⎊1 8‿4
"create: queen must have positive column"                                                                            ! 0∘Create⎊1 2‿¯2
"create: queen must have column on board"                                                                            ! 0∘Create⎊1 4‿8
"canAttack: cannot attack"                                                                                           ! 0 ≡ 2‿4 Can_attack 6‿6
"canAttack: can attack on same row"                                                                                  ! 1 ≡ 2‿4 Can_attack 2‿6
"canAttack: can attack on same column"                                                                               ! 1 ≡ 4‿5 Can_attack 2‿5
"canAttack: can attack on first diagonal"                                                                            ! 1 ≡ 2‿2 Can_attack 0‿4
"canAttack: can attack on second diagonal"                                                                           ! 1 ≡ 2‿2 Can_attack 3‿1
"canAttack: can attack on third diagonal"                                                                            ! 1 ≡ 2‿2 Can_attack 1‿1
"canAttack: can attack on fourth diagonal"                                                                           ! 1 ≡ 1‿7 Can_attack 0‿6
"canAttack: cannot attack if falling diagonals are only the same when reflected across the longest falling diagonal" ! 0 ≡ 4‿1 Can_attack 2‿5

•Out "All tests passed"
