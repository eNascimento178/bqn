⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Tree_from_traversals⟩ ← •Import "satellite.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Empty tree"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual "" Tree_from_traversals ""}
  }
  {
    description ⇐ "Tree with one item"
    Test ⇐ {𝕊 ·: ⟨'a', ⟨⟩, ⟨⟩⟩ assert.ShouldEqual "a" Tree_from_traversals "a"}
  }
  {
    description ⇐ "Tree with many items"
    Test ⇐ {𝕊 ·: ⟨'a', ⟨'i', ⟨⟩, ⟨⟩⟩, ⟨'x', ⟨'f', ⟨⟩, ⟨⟩⟩, ⟨'r', ⟨⟩, ⟨⟩⟩⟩⟩ assert.ShouldEqual "aixfr" Tree_from_traversals "iafxr"}
  }
  {
    description ⇐ "Reject traversals of different length"
    Test ⇐ {𝕊 ·: "ab" Tree_from_traversals assert._shouldFailWith_ "traversals must have the same length" "bar"}
  }
  {
    description ⇐ "Reject inconsistent traversals of same length"
    Test ⇐ {𝕊 ·: "xyz" Tree_from_traversals assert._shouldFailWith_ "traversals must have the same elements" "abc"}
  }
  {
    description ⇐ "Reject traversals with repeated items"
    Test ⇐ {𝕊 ·: "aba" Tree_from_traversals assert._shouldFailWith_ "traversals must contain unique items" "baa"}
  }
  {
    description ⇐ "A degenerate binary tree"
    Test ⇐ {𝕊 ·: ⟨'a', ⟨'b', ⟨'c', ⟨'d', ⟨⟩, ⟨⟩⟩, ⟨⟩⟩, ⟨⟩⟩, ⟨⟩⟩ assert.ShouldEqual "abcd" Tree_from_traversals "dcba"}
  }
  {
    description ⇐ "Another degenerate binary tree"
    Test ⇐ {𝕊 ·: ⟨'a', ⟨⟩, ⟨'b', ⟨⟩, ⟨'c', ⟨⟩, ⟨'d', ⟨⟩, ⟨⟩⟩⟩⟩⟩ assert.ShouldEqual "abcd" Tree_from_traversals "abcd"}
  }
  {
    description ⇐ "Tree with many more items"
    Test ⇐ {𝕊 ·: ⟨'a', ⟨'b', ⟨'d', ⟨'g', ⟨⟩, ⟨⟩⟩, ⟨'h', ⟨⟩, ⟨⟩⟩⟩, ⟨⟩⟩, ⟨'c', ⟨'e', ⟨⟩, ⟨⟩⟩, ⟨'f', ⟨'i', ⟨⟩, ⟨⟩⟩, ⟨⟩⟩⟩⟩ assert.ShouldEqual "abdghcefi" Tree_from_traversals "gdhbaecif"}
  }
⟩
