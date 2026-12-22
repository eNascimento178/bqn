⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Rows⟩ ← •Import "pascals_triangle.bqn"

suite ⇐ ⟨
  {
    description ⇐ "zero rows"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Rows 0}
  }
  {
    description ⇐ "single row"
    Test ⇐ {𝕊 ·: ⟨⟨1⟩⟩ assert.ShouldEqual Rows 1}
  }
  {
    description ⇐ "two rows"
    Test ⇐ {𝕊 ·: ⟨⟨1⟩, 1‿1⟩ assert.ShouldEqual Rows 2}
  }
  {
    description ⇐ "three rows"
    Test ⇐ {𝕊 ·: ⟨⟨1⟩, 1‿1, 1‿2‿1⟩ assert.ShouldEqual Rows 3}
  }
  {
    description ⇐ "four rows"
    Test ⇐ {𝕊 ·: ⟨⟨1⟩, 1‿1, 1‿2‿1, 1‿3‿3‿1⟩ assert.ShouldEqual Rows 4}
  }
  {
    description ⇐ "five rows"
    Test ⇐ {𝕊 ·: ⟨⟨1⟩, 1‿1, 1‿2‿1, 1‿3‿3‿1, 1‿4‿6‿4‿1⟩ assert.ShouldEqual Rows 5}
  }
  {
    description ⇐ "six rows"
    Test ⇐ {𝕊 ·: ⟨⟨1⟩, 1‿1, 1‿2‿1, 1‿3‿3‿1, 1‿4‿6‿4‿1, 1‿5‿10‿10‿5‿1⟩ assert.ShouldEqual Rows 6}
  }
  {
    description ⇐ "ten rows"
    Test ⇐ {𝕊 ·: ⟨⟨1⟩, 1‿1, 1‿2‿1, 1‿3‿3‿1, 1‿4‿6‿4‿1, 1‿5‿10‿10‿5‿1, 1‿6‿15‿20‿15‿6‿1, 1‿7‿21‿35‿35‿21‿7‿1, 1‿8‿28‿56‿70‿56‿28‿8‿1, 1‿9‿36‿84‿126‿126‿84‿36‿9‿1⟩ assert.ShouldEqual Rows 10}
  }
⟩
