⟨assert⟩ ← •Import "unittest.bqn"
⟨Gamestate⟩ ← •Import "state_of_tic_tac_toe.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Finished game where X won via left column victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"XOO", "X  ", "X  "⟩}
  }
  {
    description ⇐ "Finished game where X won via middle column victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"OXO", " X ", " X "⟩}
  }
  {
    description ⇐ "Finished game where X won via right column victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"OOX", "  X", "  X"⟩}
  }
  {
    description ⇐ "Finished game where O won via left column victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"OXX", "OX ", "O  "⟩}
  }
  {
    description ⇐ "Finished game where O won via middle column victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"XOX", " OX", " O "⟩}
  }
  {
    description ⇐ "Finished game where O won via right column victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"XXO", " XO", "  O"⟩}
  }
  {
    description ⇐ "Finished game where X won via top row victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"XXX", "XOO", "O  "⟩}
  }
  {
    description ⇐ "Finished game where X won via middle row victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"O  ", "XXX", " O "⟩}
  }
  {
    description ⇐ "Finished game where X won via bottom row victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨" OO", "O X", "XXX"⟩}
  }
  {
    description ⇐ "Finished game where O won via top row victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"OOO", "XXO", "XX "⟩}
  }
  {
    description ⇐ "Finished game where O won via middle row victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"XX ", "OOO", "X  "⟩}
  }
  {
    description ⇐ "Finished game where O won via bottom row victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"XOX", " XX", "OOO"⟩}
  }
  {
    description ⇐ "Finished game where X won via falling diagonal victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"XOO", " X ", "  X"⟩}
  }
  {
    description ⇐ "Finished game where X won via rising diagonal victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"O X", "OX ", "X  "⟩}
  }
  {
    description ⇐ "Finished game where O won via falling diagonal victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"OXX", "OOX", "X O"⟩}
  }
  {
    description ⇐ "Finished game where O won via rising diagonal victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"  O", " OX", "OXX"⟩}
  }
  {
    description ⇐ "Finished game where X won via a row and a column victory"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"XXX", "XOO", "XOO"⟩}
  }
  {
    description ⇐ "Finished game where X won via two diagonal victories"
    Test ⇐ {𝕊 ·: "win" assert.ShouldEqual Gamestate ⟨"XOX", "OXO", "XOX"⟩}
  }
  {
    description ⇐ "Draw"
    Test ⇐ {𝕊 ·: "draw" assert.ShouldEqual Gamestate ⟨"XOX", "XXO", "OXO"⟩}
  }
  {
    description ⇐ "Another draw"
    Test ⇐ {𝕊 ·: "draw" assert.ShouldEqual Gamestate ⟨"XXO", "OXX", "XOO"⟩}
  }
  {
    description ⇐ "Ongoing game: one move in"
    Test ⇐ {𝕊 ·: "ongoing" assert.ShouldEqual Gamestate ⟨"   ", "X  ", "   "⟩}
  }
  {
    description ⇐ "Ongoing game: two moves in"
    Test ⇐ {𝕊 ·: "ongoing" assert.ShouldEqual Gamestate ⟨"O  ", " X ", "   "⟩}
  }
  {
    description ⇐ "Ongoing game: five moves in"
    Test ⇐ {𝕊 ·: "ongoing" assert.ShouldEqual Gamestate ⟨"X  ", " XO", "OX "⟩}
  }
  {
    description ⇐ "Invalid board: X went twice"
    Test ⇐ {𝕊 ·: Gamestate assert._shouldFailWith_ "Wrong turn order: X went twice" ⟨"XX ", "   ", "   "⟩}
  }
  {
    description ⇐ "Invalid board: O started"
    Test ⇐ {𝕊 ·: Gamestate assert._shouldFailWith_ "Wrong turn order: O started" ⟨"OOX", "   ", "   "⟩}
  }
  {
    description ⇐ "Invalid board: X won and O kept playing"
    Test ⇐ {𝕊 ·: Gamestate assert._shouldFailWith_ "Impossible board: game should have ended after the game was won" ⟨"XXX", "OOO", "   "⟩}
  }
  {
    description ⇐ "Invalid board: players kept playing after a win"
    Test ⇐ {𝕊 ·: Gamestate assert._shouldFailWith_ "Impossible board: game should have ended after the game was won" ⟨"XXX", "OOO", "XOX"⟩}
  }
  {
    description ⇐ "Invalid board: O kept playing after X wins"
    Test ⇐ {𝕊 ·: Gamestate assert._shouldFailWith_ "Impossible board: game should have ended after the game was won" ⟨"OO ", "XXX", " O "⟩}
  }
  {
    description ⇐ "Invalid board: X kept playing after O wins"
    Test ⇐ {𝕊 ·: Gamestate assert._shouldFailWith_ "Impossible board: game should have ended after the game was won" ⟨"XX ", "OOO", " XX"⟩}
  }
⟩
