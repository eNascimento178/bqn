⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Rectangles⟩ ← •Import "rectangles.bqn"

suite ⇐ ⟨
  {
    description ⇐ "no rows"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Rectangles ⟨⟩}
  }
  {
    description ⇐ "no columns"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Rectangles ⟨""⟩}
  }
  {
    description ⇐ "no rectangles"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Rectangles ⟨" "⟩}
  }
  {
    description ⇐ "one rectangle"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Rectangles ⟨"+-+", "| |", "+-+"⟩}
  }
  {
    description ⇐ "two rectangles without shared parts"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Rectangles ⟨"  +-+", "  | |", "+-+-+", "| |  ", "+-+  "⟩}
  }
  {
    description ⇐ "five rectangles with shared parts"
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual Rectangles ⟨"  +-+", "  | |", "+-+-+", "| | |", "+-+-+"⟩}
  }
  {
    description ⇐ "rectangle of height 1 is counted"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Rectangles ⟨"+--+", "+--+"⟩}
  }
  {
    description ⇐ "rectangle of width 1 is counted"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Rectangles ⟨"++", "||", "++"⟩}
  }
  {
    description ⇐ "1x1 square is counted"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Rectangles ⟨"++", "++"⟩}
  }
  {
    description ⇐ "only complete rectangles are counted"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Rectangles ⟨"  +-+", "    |", "+-+-+", "| | -", "+-+-+"⟩}
  }
  {
    description ⇐ "rectangles can be of different sizes"
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Rectangles ⟨"+------+----+", "|      |    |", "+---+--+    |", "|   |       |", "+---+-------+"⟩}
  }
  {
    description ⇐ "corner is required for a rectangle to be complete"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Rectangles ⟨"+------+----+", "|      |    |", "+------+    |", "|   |       |", "+---+-------+"⟩}
  }
  {
    description ⇐ "large input with many rectangles"
    Test ⇐ {𝕊 ·: 60 assert.ShouldEqual Rectangles ⟨"+---+--+----+", "|   +--+----+", "+---+--+    |", "|   +--+----+", "+---+--+--+-+", "+---+--+--+-+", "+------+  | |", "          +-+"⟩}
  }
  {
    description ⇐ "rectangles must have four sides"
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual Rectangles ⟨"+-+ +-+", "| | | |", "+-+-+-+", "  | |  ", "+-+-+-+", "| | | |", "+-+ +-+"⟩}
  }
⟩
