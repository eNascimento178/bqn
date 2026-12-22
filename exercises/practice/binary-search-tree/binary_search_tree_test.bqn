⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Data, Sorted_data⟩ ← •Import "binary_search_tree.bqn"

suite ⇐ ⟨
  {
    description ⇐ "data: data is retained"
    Test ⇐ {𝕊 ·: ⟨4, ⟨⟩, ⟨⟩⟩ assert.ShouldEqual Data ⟨4⟩}
  }
  {
    description ⇐ "data: smaller number at left node"
    Test ⇐ {𝕊 ·: ⟨4, ⟨2, ⟨⟩, ⟨⟩⟩, ⟨⟩⟩ assert.ShouldEqual Data 4‿2}
  }
  {
    description ⇐ "data: same number at left node"
    Test ⇐ {𝕊 ·: ⟨4, ⟨4, ⟨⟩, ⟨⟩⟩, ⟨⟩⟩ assert.ShouldEqual Data 4‿4}
  }
  {
    description ⇐ "data: greater number at right node"
    Test ⇐ {𝕊 ·: ⟨4, ⟨⟩, ⟨5, ⟨⟩, ⟨⟩⟩⟩ assert.ShouldEqual Data 4‿5}
  }
  {
    description ⇐ "data: can create complex tree"
    Test ⇐ {𝕊 ·: ⟨4, ⟨2, ⟨1, ⟨⟩, ⟨⟩⟩, ⟨3, ⟨⟩, ⟨⟩⟩⟩, ⟨6, ⟨5, ⟨⟩, ⟨⟩⟩, ⟨7, ⟨⟩, ⟨⟩⟩⟩⟩ assert.ShouldEqual Data 4‿2‿6‿1‿3‿5‿7}
  }
  {
    description ⇐ "sortedData: can sort single number"
    Test ⇐ {𝕊 ·: ⟨2⟩ assert.ShouldEqual Sorted_data ⟨2⟩}
  }
  {
    description ⇐ "sortedData: can sort if second number is smaller than first"
    Test ⇐ {𝕊 ·: 1‿2 assert.ShouldEqual Sorted_data 2‿1}
  }
  {
    description ⇐ "sortedData: can sort if second number is same as first"
    Test ⇐ {𝕊 ·: 2‿2 assert.ShouldEqual Sorted_data 2‿2}
  }
  {
    description ⇐ "sortedData: can sort if second number is greater than first"
    Test ⇐ {𝕊 ·: 2‿3 assert.ShouldEqual Sorted_data 2‿3}
  }
  {
    description ⇐ "sortedData: can sort complex tree"
    Test ⇐ {𝕊 ·: 1‿2‿3‿5‿6‿7 assert.ShouldEqual Sorted_data 2‿1‿3‿6‿7‿5}
  }
⟩
