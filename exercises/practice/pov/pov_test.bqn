⟨assert⟩ ← •Import "../../unittest.bqn"
⟨From_pov, Path_to⟩ ← •Import "pov.bqn"

# Trees are equal when they are equal with their children sorted
Sort ← {𝕊 label‿children: ⟨label, ∧Sort¨children⟩}

suite ⇐ ⟨
  {
    description ⇐ "Results in the same tree if the input tree is a singleton"
    Test ⇐ {𝕊 ·: (Sort ⟨"x", ⟨⟩⟩) assert.ShouldEqual Sort ⟨"x", ⟨⟩⟩ From_pov "x"}
  }
  {
    description ⇐ "Can reroot a tree with a parent and one sibling"
    Test ⇐ {𝕊 ·: (Sort ⟨"x", ⟨⟨"parent", ⟨⟨"sibling", ⟨⟩⟩⟩⟩⟩⟩) assert.ShouldEqual Sort ⟨"parent", ⟨⟨"x", ⟨⟩⟩, ⟨"sibling", ⟨⟩⟩⟩⟩ From_pov "x"}
  }
  {
    description ⇐ "Can reroot a tree with a parent and many siblings"
    Test ⇐ {𝕊 ·: (Sort ⟨"x", ⟨⟨"parent", ⟨⟨"a", ⟨⟩⟩, ⟨"b", ⟨⟩⟩, ⟨"c", ⟨⟩⟩⟩⟩⟩⟩) assert.ShouldEqual Sort ⟨"parent", ⟨⟨"a", ⟨⟩⟩, ⟨"x", ⟨⟩⟩, ⟨"b", ⟨⟩⟩, ⟨"c", ⟨⟩⟩⟩⟩ From_pov "x"}
  }
  {
    description ⇐ "Can reroot a tree with new root deeply nested in tree"
    Test ⇐ {𝕊 ·: (Sort ⟨"x", ⟨⟨"level-3", ⟨⟨"level-2", ⟨⟨"level-1", ⟨⟨"level-0", ⟨⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩) assert.ShouldEqual Sort ⟨"level-0", ⟨⟨"level-1", ⟨⟨"level-2", ⟨⟨"level-3", ⟨⟨"x", ⟨⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩ From_pov "x"}
  }
  {
    description ⇐ "Moves children of the new root to same level as former parent"
    Test ⇐ {𝕊 ·: (Sort ⟨"x", ⟨⟨"kid-0", ⟨⟩⟩, ⟨"kid-1", ⟨⟩⟩, ⟨"parent", ⟨⟩⟩⟩⟩) assert.ShouldEqual Sort ⟨"parent", ⟨⟨"x", ⟨⟨"kid-0", ⟨⟩⟩, ⟨"kid-1", ⟨⟩⟩⟩⟩⟩⟩ From_pov "x"}
  }
  {
    description ⇐ "Can reroot a complex tree with cousins"
    Test ⇐ {𝕊 ·: (Sort ⟨"x", ⟨⟨"kid-1", ⟨⟩⟩, ⟨"kid-0", ⟨⟩⟩, ⟨"parent", ⟨⟨"sibling-0", ⟨⟩⟩, ⟨"sibling-1", ⟨⟩⟩, ⟨"grandparent", ⟨⟨"uncle", ⟨⟨"cousin-0", ⟨⟩⟩, ⟨"cousin-1", ⟨⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩) assert.ShouldEqual Sort ⟨"grandparent", ⟨⟨"parent", ⟨⟨"x", ⟨⟨"kid-0", ⟨⟩⟩, ⟨"kid-1", ⟨⟩⟩⟩⟩, ⟨"sibling-0", ⟨⟩⟩, ⟨"sibling-1", ⟨⟩⟩⟩⟩, ⟨"uncle", ⟨⟨"cousin-0", ⟨⟩⟩, ⟨"cousin-1", ⟨⟩⟩⟩⟩⟩⟩ From_pov "x"}
  }
  {
    description ⇐ "Errors if target does not exist in a singleton tree"
    Test ⇐ {𝕊 ·: ⟨"x", ⟨⟩⟩ From_pov assert._shouldFailWith_ "Tree could not be reoriented" "nonexistent"}
  }
  {
    description ⇐ "Errors if target does not exist in a large tree"
    Test ⇐ {𝕊 ·: ⟨"parent", ⟨⟨"x", ⟨⟨"kid-0", ⟨⟩⟩, ⟨"kid-1", ⟨⟩⟩⟩⟩, ⟨"sibling-0", ⟨⟩⟩, ⟨"sibling-1", ⟨⟩⟩⟩⟩ From_pov assert._shouldFailWith_ "Tree could not be reoriented" "nonexistent"}
  }
  {
    description ⇐ "Can find path to parent"
    Test ⇐ {𝕊 ·: ⟨"x", "parent"⟩ assert.ShouldEqual ⟨"parent", ⟨⟨"x", ⟨⟩⟩, ⟨"sibling", ⟨⟩⟩⟩⟩ Path_to ⟨"x", "parent"⟩}
  }
  {
    description ⇐ "Can find path to sibling"
    Test ⇐ {𝕊 ·: ⟨"x", "parent", "b"⟩ assert.ShouldEqual ⟨"parent", ⟨⟨"a", ⟨⟩⟩, ⟨"x", ⟨⟩⟩, ⟨"b", ⟨⟩⟩, ⟨"c", ⟨⟩⟩⟩⟩ Path_to ⟨"x", "b"⟩}
  }
  {
    description ⇐ "Can find path to cousin"
    Test ⇐ {𝕊 ·: ⟨"x", "parent", "grandparent", "uncle", "cousin-1"⟩ assert.ShouldEqual ⟨"grandparent", ⟨⟨"parent", ⟨⟨"x", ⟨⟨"kid-0", ⟨⟩⟩, ⟨"kid-1", ⟨⟩⟩⟩⟩, ⟨"sibling-0", ⟨⟩⟩, ⟨"sibling-1", ⟨⟩⟩⟩⟩, ⟨"uncle", ⟨⟨"cousin-0", ⟨⟩⟩, ⟨"cousin-1", ⟨⟩⟩⟩⟩⟩⟩ Path_to ⟨"x", "cousin-1"⟩}
  }
  {
    description ⇐ "Can find path not involving root"
    Test ⇐ {𝕊 ·: ⟨"x", "parent", "sibling-1"⟩ assert.ShouldEqual ⟨"grandparent", ⟨⟨"parent", ⟨⟨"x", ⟨⟩⟩, ⟨"sibling-0", ⟨⟩⟩, ⟨"sibling-1", ⟨⟩⟩⟩⟩⟩⟩ Path_to ⟨"x", "sibling-1"⟩}
  }
  {
    description ⇐ "Can find path from nodes other than x"
    Test ⇐ {𝕊 ·: ⟨"a", "parent", "c"⟩ assert.ShouldEqual ⟨"parent", ⟨⟨"a", ⟨⟩⟩, ⟨"x", ⟨⟩⟩, ⟨"b", ⟨⟩⟩, ⟨"c", ⟨⟩⟩⟩⟩ Path_to ⟨"a", "c"⟩}
  }
  {
    description ⇐ "Errors if destination does not exist"
    Test ⇐ {𝕊 ·: ⟨"parent", ⟨⟨"x", ⟨⟨"kid-0", ⟨⟩⟩, ⟨"kid-1", ⟨⟩⟩⟩⟩, ⟨"sibling-0", ⟨⟩⟩, ⟨"sibling-1", ⟨⟩⟩⟩⟩ Path_to assert._shouldFailWith_ "No path found" ⟨"x", "nonexistent"⟩}
  }
  {
    description ⇐ "Errors if source does not exist"
    Test ⇐ {𝕊 ·: ⟨"parent", ⟨⟨"x", ⟨⟨"kid-0", ⟨⟩⟩, ⟨"kid-1", ⟨⟩⟩⟩⟩, ⟨"sibling-0", ⟨⟩⟩, ⟨"sibling-1", ⟨⟩⟩⟩⟩ Path_to assert._shouldFailWith_ "No path found" ⟨"nonexistent", "x"⟩}
  }
⟩
