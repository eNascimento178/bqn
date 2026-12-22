⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Territory, Territories⟩ ← •Import "go_counting.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Black corner territory on 5x5 board"
    Test ⇐ {𝕊 ·: ⟨"BLACK", ⟨0‿0, 0‿1, 1‿0⟩⟩ assert.ShouldEqual 0‿1 Territory ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩}
  }
  {
    description ⇐ "White center territory on 5x5 board"
    Test ⇐ {𝕊 ·: ⟨"WHITE", ⟨2‿3⟩⟩ assert.ShouldEqual 2‿3 Territory ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩}
  }
  {
    description ⇐ "Open corner territory on 5x5 board"
    Test ⇐ {𝕊 ·: ⟨"NONE", ⟨0‿3, 0‿4, 1‿4⟩⟩ assert.ShouldEqual 1‿4 Territory ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩}
  }
  {
    description ⇐ "A stone and not a territory on 5x5 board"
    Test ⇐ {𝕊 ·: ⟨"NONE", ⟨⟩⟩ assert.ShouldEqual 1‿1 Territory ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩}
  }
  {
    description ⇐ "Invalid because X is too low for 5x5 board"
    Test ⇐ {𝕊 ·: ¯1‿1 Territory assert._shouldFailWith_ "Invalid coordinate" ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩}
  }
  {
    description ⇐ "Invalid because X is too high for 5x5 board"
    Test ⇐ {𝕊 ·: 5‿1 Territory assert._shouldFailWith_ "Invalid coordinate" ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩}
  }
  {
    description ⇐ "Invalid because Y is too low for 5x5 board"
    Test ⇐ {𝕊 ·: 1‿¯1 Territory assert._shouldFailWith_ "Invalid coordinate" ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩}
  }
  {
    description ⇐ "Invalid because Y is too high for 5x5 board"
    Test ⇐ {𝕊 ·: 1‿5 Territory assert._shouldFailWith_ "Invalid coordinate" ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩}
  }
  {
    description ⇐ "One territory is the whole board"
    Test ⇐ {𝕊 ·: ⟨⟨⟩, ⟨⟩, ⟨0‿0⟩⟩ assert.ShouldEqual Territories ⟨" "⟩}
  }
  {
    description ⇐ "Two territory rectangular board"
    Test ⇐ {𝕊 ·: ⟨⟨0‿0, 0‿1⟩, ⟨3‿0, 3‿1⟩, ⟨⟩⟩ assert.ShouldEqual Territories ⟨" BW ", " BW "⟩}
  }
  {
    description ⇐ "Two region rectangular board"
    Test ⇐ {𝕊 ·: ⟨⟨0‿0, 2‿0⟩, ⟨⟩, ⟨⟩⟩ assert.ShouldEqual Territories ⟨" B "⟩}
  }
⟩
