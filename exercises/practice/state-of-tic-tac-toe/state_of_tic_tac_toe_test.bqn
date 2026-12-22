⟨Gamestate⟩ ← •Import "state_of_tic_tac_toe.bqn"

"Finished game where X won via left column victory"        ! "win" ≡ Gamestate ⟨"XOO", "X  ", "X  "⟩
"Finished game where X won via middle column victory"      ! "win" ≡ Gamestate ⟨"OXO", " X ", " X "⟩
"Finished game where X won via right column victory"       ! "win" ≡ Gamestate ⟨"OOX", "  X", "  X"⟩
"Finished game where O won via left column victory"        ! "win" ≡ Gamestate ⟨"OXX", "OX ", "O  "⟩
"Finished game where O won via middle column victory"      ! "win" ≡ Gamestate ⟨"XOX", " OX", " O "⟩
"Finished game where O won via right column victory"       ! "win" ≡ Gamestate ⟨"XXO", " XO", "  O"⟩
"Finished game where X won via top row victory"            ! "win" ≡ Gamestate ⟨"XXX", "XOO", "O  "⟩
"Finished game where X won via middle row victory"         ! "win" ≡ Gamestate ⟨"O  ", "XXX", " O "⟩
"Finished game where X won via bottom row victory"         ! "win" ≡ Gamestate ⟨" OO", "O X", "XXX"⟩
"Finished game where O won via top row victory"            ! "win" ≡ Gamestate ⟨"OOO", "XXO", "XX "⟩
"Finished game where O won via middle row victory"         ! "win" ≡ Gamestate ⟨"XX ", "OOO", "X  "⟩
"Finished game where O won via bottom row victory"         ! "win" ≡ Gamestate ⟨"XOX", " XX", "OOO"⟩
"Finished game where X won via falling diagonal victory"   ! "win" ≡ Gamestate ⟨"XOO", " X ", "  X"⟩
"Finished game where X won via rising diagonal victory"    ! "win" ≡ Gamestate ⟨"O X", "OX ", "X  "⟩
"Finished game where O won via falling diagonal victory"   ! "win" ≡ Gamestate ⟨"OXX", "OOX", "X O"⟩
"Finished game where O won via rising diagonal victory"    ! "win" ≡ Gamestate ⟨"  O", " OX", "OXX"⟩
"Finished game where X won via a row and a column victory" ! "win" ≡ Gamestate ⟨"XXX", "XOO", "XOO"⟩
"Finished game where X won via two diagonal victories"     ! "win" ≡ Gamestate ⟨"XOX", "OXO", "XOX"⟩
"Draw"                                                     ! "draw" ≡ Gamestate ⟨"XOX", "XXO", "OXO"⟩
"Another draw"                                             ! "draw" ≡ Gamestate ⟨"XXO", "OXX", "XOO"⟩
"Ongoing game: one move in"                                ! "ongoing" ≡ Gamestate ⟨"   ", "X  ", "   "⟩
"Ongoing game: two moves in"                               ! "ongoing" ≡ Gamestate ⟨"O  ", " X ", "   "⟩
"Ongoing game: five moves in"                              ! "ongoing" ≡ Gamestate ⟨"X  ", " XO", "OX "⟩
"Invalid board: X went twice"                              ! 0∘Gamestate⎊1 ⟨"XX ", "   ", "   "⟩
"Invalid board: O started"                                 ! 0∘Gamestate⎊1 ⟨"OOX", "   ", "   "⟩
"Invalid board: X won and O kept playing"                  ! 0∘Gamestate⎊1 ⟨"XXX", "OOO", "   "⟩
"Invalid board: players kept playing after a win"          ! 0∘Gamestate⎊1 ⟨"XXX", "OOO", "XOX"⟩

•Out "All tests passed"
