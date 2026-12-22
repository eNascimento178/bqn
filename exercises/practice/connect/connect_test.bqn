⟨Winner⟩ ← •Import "connect.bqn"

"an empty board has no winner"            ! "" ≡ Winner ⟨". . . . .", " . . . . .", "  . . . . .", "   . . . . .", "    . . . . ."⟩
"X can win on a 1x1 board"                ! "X" ≡ Winner ⟨"X"⟩
"O can win on a 1x1 board"                ! "O" ≡ Winner ⟨"O"⟩
"only edges does not make a winner"       ! "" ≡ Winner ⟨"O O O X", " X . . X", "  X . . X", "   X O O O"⟩
"illegal diagonal does not make a winner" ! "" ≡ Winner ⟨"X O . .", " O X X X", "  O X O .", "   . O X .", "    X X O O"⟩
"nobody wins crossing adjacent angles"    ! "" ≡ Winner ⟨"X . . .", " . X O .", "  O . X O", "   . O . X", "    . . O ."⟩
"X wins crossing from left to right"      ! "X" ≡ Winner ⟨". O . .", " O X X X", "  O X O .", "   X X O X", "    . O X ."⟩
"X wins with left-hand dead end fork"     ! "X" ≡ Winner ⟨". . X .", " X X . .", "  . X X X", "   O O O O"⟩
"X wins with right-hand dead end fork"    ! "X" ≡ Winner ⟨". . X X", " X X . .", "  . X X .", "   O O O O"⟩
"O wins crossing from top to bottom"      ! "O" ≡ Winner ⟨". O . .", " O X X X", "  O O O .", "   X X O X", "    . O X ."⟩
"X wins using a convoluted path"          ! "X" ≡ Winner ⟨". X X . .", " X . X . X", "  . X . X .", "   . X X . .", "    O O O O O"⟩
"X wins using a spiral path"              ! "X" ≡ Winner ⟨"O X X X X X X X X", " O X O O O O O O O", "  O X O X X X X X O", "   O X O X O O O X O", "    O X O X X X O X O", "     O X O O O X O X O", "      O X X X X X O X O", "       O O O O O O O X O", "        X X X X X X X X O"⟩

•Out "All tests passed"
