⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Winner⟩ ← •Import "connect.bqn"

suite ⇐ ⟨
  {
    description ⇐ "an empty board has no winner"
    Test ⇐ {𝕊 ·: "" assert.ShouldEqual Winner ⟨". . . . .", " . . . . .", "  . . . . .", "   . . . . .", "    . . . . ."⟩}
  }
  {
    description ⇐ "X can win on a 1x1 board"
    Test ⇐ {𝕊 ·: "X" assert.ShouldEqual Winner ⟨"X"⟩}
  }
  {
    description ⇐ "O can win on a 1x1 board"
    Test ⇐ {𝕊 ·: "O" assert.ShouldEqual Winner ⟨"O"⟩}
  }
  {
    description ⇐ "only edges does not make a winner"
    Test ⇐ {𝕊 ·: "" assert.ShouldEqual Winner ⟨"O O O X", " X . . X", "  X . . X", "   X O O O"⟩}
  }
  {
    description ⇐ "illegal diagonal does not make a winner"
    Test ⇐ {𝕊 ·: "" assert.ShouldEqual Winner ⟨"X O . .", " O X X X", "  O X O .", "   . O X .", "    X X O O"⟩}
  }
  {
    description ⇐ "nobody wins crossing adjacent angles"
    Test ⇐ {𝕊 ·: "" assert.ShouldEqual Winner ⟨"X . . .", " . X O .", "  O . X O", "   . O . X", "    . . O ."⟩}
  }
  {
    description ⇐ "X wins crossing from left to right"
    Test ⇐ {𝕊 ·: "X" assert.ShouldEqual Winner ⟨". O . .", " O X X X", "  O X O .", "   X X O X", "    . O X ."⟩}
  }
  {
    description ⇐ "X wins with left-hand dead end fork"
    Test ⇐ {𝕊 ·: "X" assert.ShouldEqual Winner ⟨". . X .", " X X . .", "  . X X X", "   O O O O"⟩}
  }
  {
    description ⇐ "X wins with right-hand dead end fork"
    Test ⇐ {𝕊 ·: "X" assert.ShouldEqual Winner ⟨". . X X", " X X . .", "  . X X .", "   O O O O"⟩}
  }
  {
    description ⇐ "O wins crossing from top to bottom"
    Test ⇐ {𝕊 ·: "O" assert.ShouldEqual Winner ⟨". O . .", " O X X X", "  O O O .", "   X X O X", "    . O X ."⟩}
  }
  {
    description ⇐ "X wins using a convoluted path"
    Test ⇐ {𝕊 ·: "X" assert.ShouldEqual Winner ⟨". X X . .", " X . X . X", "  . X . X .", "   . X X . .", "    O O O O O"⟩}
  }
  {
    description ⇐ "X wins using a spiral path"
    Test ⇐ {𝕊 ·: "X" assert.ShouldEqual Winner ⟨"O X X X X X X X X", " O X O O O O O O O", "  O X O X X X X X O", "   O X O X O O O X O", "    O X O X X X O X O", "     O X O O O X O X O", "      O X X X X X O X O", "       O O O O O O O X O", "        X X X X X X X X O"⟩}
  }
⟩
