⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Row, Column⟩ ← •Import "matrix.bqn"

suite ⇐ ⟨
  {
    description ⇐ "row: extract row from one number matrix"
    Test ⇐ {𝕊 ·: ⟨1⟩ assert.ShouldEqual "1" Row 1}
  }
  {
    description ⇐ "row: can extract row"
    Test ⇐ {𝕊 ·: 3‿4 assert.ShouldEqual ("1 2"∾(@+⟨10⟩)∾"3 4") Row 2}
  }
  {
    description ⇐ "row: extract row where numbers have different widths"
    Test ⇐ {𝕊 ·: 10‿20 assert.ShouldEqual ("1 2"∾(@+⟨10⟩)∾"10 20") Row 2}
  }
  {
    description ⇐ "row: can extract row from non-square matrix with no corresponding column"
    Test ⇐ {𝕊 ·: 8‿7‿6 assert.ShouldEqual ("1 2 3"∾(@+⟨10⟩)∾"4 5 6"∾(@+⟨10⟩)∾"7 8 9"∾(@+⟨10⟩)∾"8 7 6") Row 4}
  }
  {
    description ⇐ "column: extract column from one number matrix"
    Test ⇐ {𝕊 ·: ⟨1⟩ assert.ShouldEqual "1" Column 1}
  }
  {
    description ⇐ "column: can extract column"
    Test ⇐ {𝕊 ·: 3‿6‿9 assert.ShouldEqual ("1 2 3"∾(@+⟨10⟩)∾"4 5 6"∾(@+⟨10⟩)∾"7 8 9") Column 3}
  }
  {
    description ⇐ "column: can extract column from non-square matrix with no corresponding row"
    Test ⇐ {𝕊 ·: 4‿8‿6 assert.ShouldEqual ("1 2 3 4"∾(@+⟨10⟩)∾"5 6 7 8"∾(@+⟨10⟩)∾"9 8 7 6") Column 4}
  }
  {
    description ⇐ "column: extract column where numbers have different widths"
    Test ⇐ {𝕊 ·: 1903‿3‿4 assert.ShouldEqual ("89 1903 3"∾(@+⟨10⟩)∾"18 3 1"∾(@+⟨10⟩)∾"9 4 800") Column 2}
  }
⟩
