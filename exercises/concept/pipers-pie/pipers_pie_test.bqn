⟨assert⟩ ← •Import "unittest.bqn"
⟨Double_factorial, Pyramid, Count_pies⟩ ← •Import "pipers_pie.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Count the pairs: an even number"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 48 assert.ShouldEqual Double_factorial 6}
  }
  {
    description ⇐ "Count the pairs: no pies"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Double_factorial 0}
  }
  {
    description ⇐ "Count the pairs: one pie"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Double_factorial 1}
  }
  {
    description ⇐ "Count the pairs: an odd number"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 105 assert.ShouldEqual Double_factorial 7}
  }
  {
    description ⇐ "Build a pyramid: three layers"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 14 assert.ShouldEqual Pyramid 3}
  }
  {
    description ⇐ "Build a pyramid: one layer"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Pyramid 1}
  }
  {
    description ⇐ "Build a pyramid: no layers"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Pyramid 0}
  }
  {
    description ⇐ "Count the pies in the boxes: a box in a box"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 6 assert.ShouldEqual Count_pies ⟨1, ⟨2, 3⟩⟩}
  }
  {
    description ⇐ "Count the pies in the boxes: many boxes"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 10 assert.ShouldEqual Count_pies ⟨⟨1, ⟨2⟩⟩, 3, ⟨⟨⟨4⟩⟩⟩⟩}
  }
  {
    description ⇐ "Count the pies in the boxes: no other boxes"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual Count_pies 2‿3}
  }
  {
    description ⇐ "Count the pies in the boxes: an empty box"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Count_pies ⟨⟩}
  }
⟩
