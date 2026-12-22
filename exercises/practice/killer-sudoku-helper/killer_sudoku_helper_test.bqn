⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Combinations⟩ ← •Import "killer_sudoku_helper.bqn"

suite ⇐ ⟨
  {
    description ⇐ "1"
    Test ⇐ {𝕊 ·: ⟨⟨1⟩⟩ assert.ShouldEqual Combinations ⟨1, 1, ⟨⟩⟩}
  }
  {
    description ⇐ "2"
    Test ⇐ {𝕊 ·: ⟨⟨2⟩⟩ assert.ShouldEqual Combinations ⟨2, 1, ⟨⟩⟩}
  }
  {
    description ⇐ "3"
    Test ⇐ {𝕊 ·: ⟨⟨3⟩⟩ assert.ShouldEqual Combinations ⟨3, 1, ⟨⟩⟩}
  }
  {
    description ⇐ "4"
    Test ⇐ {𝕊 ·: ⟨⟨4⟩⟩ assert.ShouldEqual Combinations ⟨4, 1, ⟨⟩⟩}
  }
  {
    description ⇐ "5"
    Test ⇐ {𝕊 ·: ⟨⟨5⟩⟩ assert.ShouldEqual Combinations ⟨5, 1, ⟨⟩⟩}
  }
  {
    description ⇐ "6"
    Test ⇐ {𝕊 ·: ⟨⟨6⟩⟩ assert.ShouldEqual Combinations ⟨6, 1, ⟨⟩⟩}
  }
  {
    description ⇐ "7"
    Test ⇐ {𝕊 ·: ⟨⟨7⟩⟩ assert.ShouldEqual Combinations ⟨7, 1, ⟨⟩⟩}
  }
  {
    description ⇐ "8"
    Test ⇐ {𝕊 ·: ⟨⟨8⟩⟩ assert.ShouldEqual Combinations ⟨8, 1, ⟨⟩⟩}
  }
  {
    description ⇐ "9"
    Test ⇐ {𝕊 ·: ⟨⟨9⟩⟩ assert.ShouldEqual Combinations ⟨9, 1, ⟨⟩⟩}
  }
  {
    description ⇐ "Cage with sum 45 contains all digits 1:9"
    Test ⇐ {𝕊 ·: ⟨1‿2‿3‿4‿5‿6‿7‿8‿9⟩ assert.ShouldEqual Combinations ⟨45, 9, ⟨⟩⟩}
  }
  {
    description ⇐ "Cage with only 1 possible combination"
    Test ⇐ {𝕊 ·: ⟨1‿2‿4⟩ assert.ShouldEqual Combinations ⟨7, 3, ⟨⟩⟩}
  }
  {
    description ⇐ "Cage with several combinations"
    Test ⇐ {𝕊 ·: ⟨1‿9, 2‿8, 3‿7, 4‿6⟩ assert.ShouldEqual Combinations ⟨10, 2, ⟨⟩⟩}
  }
  {
    description ⇐ "Cage with several combinations that is restricted"
    Test ⇐ {𝕊 ·: ⟨2‿8, 3‿7⟩ assert.ShouldEqual Combinations ⟨10, 2, 1‿4⟩}
  }
⟩
