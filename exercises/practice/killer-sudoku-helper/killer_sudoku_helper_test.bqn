⟨Combinations⟩ ← •Import "killer_sudoku_helper.bqn"

"1"                                                 ! ⟨⟨1⟩⟩ ≡ Combinations ⟨1, 1, ⟨⟩⟩
"2"                                                 ! ⟨⟨2⟩⟩ ≡ Combinations ⟨2, 1, ⟨⟩⟩
"3"                                                 ! ⟨⟨3⟩⟩ ≡ Combinations ⟨3, 1, ⟨⟩⟩
"4"                                                 ! ⟨⟨4⟩⟩ ≡ Combinations ⟨4, 1, ⟨⟩⟩
"5"                                                 ! ⟨⟨5⟩⟩ ≡ Combinations ⟨5, 1, ⟨⟩⟩
"6"                                                 ! ⟨⟨6⟩⟩ ≡ Combinations ⟨6, 1, ⟨⟩⟩
"7"                                                 ! ⟨⟨7⟩⟩ ≡ Combinations ⟨7, 1, ⟨⟩⟩
"8"                                                 ! ⟨⟨8⟩⟩ ≡ Combinations ⟨8, 1, ⟨⟩⟩
"9"                                                 ! ⟨⟨9⟩⟩ ≡ Combinations ⟨9, 1, ⟨⟩⟩
"Cage with sum 45 contains all digits 1:9"          ! ⟨1‿2‿3‿4‿5‿6‿7‿8‿9⟩ ≡ Combinations ⟨45, 9, ⟨⟩⟩
"Cage with only 1 possible combination"             ! ⟨1‿2‿4⟩ ≡ Combinations ⟨7, 3, ⟨⟩⟩
"Cage with several combinations"                    ! ⟨1‿9, 2‿8, 3‿7, 4‿6⟩ ≡ Combinations ⟨10, 2, ⟨⟩⟩
"Cage with several combinations that is restricted" ! ⟨2‿8, 3‿7⟩ ≡ Combinations ⟨10, 2, 1‿4⟩

•Out "All tests passed"
