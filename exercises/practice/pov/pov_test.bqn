⟨From_pov, Path_to⟩ ← •Import "pov.bqn"

# Trees are equal when they are equal with their children sorted
Sort ← {𝕊 label‿children: ⟨label, ∧Sort¨children⟩}

"Results in the same tree if the input tree is a singleton"     ! (Sort ⟨"x", ⟨⟩⟩) ≡ Sort ⟨"x", ⟨⟩⟩ From_pov "x"
"Can reroot a tree with a parent and one sibling"               ! (Sort ⟨"x", ⟨⟨"parent", ⟨⟨"sibling", ⟨⟩⟩⟩⟩⟩⟩) ≡ Sort ⟨"parent", ⟨⟨"x", ⟨⟩⟩, ⟨"sibling", ⟨⟩⟩⟩⟩ From_pov "x"
"Can reroot a tree with a parent and many siblings"             ! (Sort ⟨"x", ⟨⟨"parent", ⟨⟨"a", ⟨⟩⟩, ⟨"b", ⟨⟩⟩, ⟨"c", ⟨⟩⟩⟩⟩⟩⟩) ≡ Sort ⟨"parent", ⟨⟨"a", ⟨⟩⟩, ⟨"x", ⟨⟩⟩, ⟨"b", ⟨⟩⟩, ⟨"c", ⟨⟩⟩⟩⟩ From_pov "x"
"Can reroot a tree with new root deeply nested in tree"         ! (Sort ⟨"x", ⟨⟨"level-3", ⟨⟨"level-2", ⟨⟨"level-1", ⟨⟨"level-0", ⟨⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩) ≡ Sort ⟨"level-0", ⟨⟨"level-1", ⟨⟨"level-2", ⟨⟨"level-3", ⟨⟨"x", ⟨⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩ From_pov "x"
"Moves children of the new root to same level as former parent" ! (Sort ⟨"x", ⟨⟨"kid-0", ⟨⟩⟩, ⟨"kid-1", ⟨⟩⟩, ⟨"parent", ⟨⟩⟩⟩⟩) ≡ Sort ⟨"parent", ⟨⟨"x", ⟨⟨"kid-0", ⟨⟩⟩, ⟨"kid-1", ⟨⟩⟩⟩⟩⟩⟩ From_pov "x"
"Can reroot a complex tree with cousins"                        ! (Sort ⟨"x", ⟨⟨"kid-1", ⟨⟩⟩, ⟨"kid-0", ⟨⟩⟩, ⟨"parent", ⟨⟨"sibling-0", ⟨⟩⟩, ⟨"sibling-1", ⟨⟩⟩, ⟨"grandparent", ⟨⟨"uncle", ⟨⟨"cousin-0", ⟨⟩⟩, ⟨"cousin-1", ⟨⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩) ≡ Sort ⟨"grandparent", ⟨⟨"parent", ⟨⟨"x", ⟨⟨"kid-0", ⟨⟩⟩, ⟨"kid-1", ⟨⟩⟩⟩⟩, ⟨"sibling-0", ⟨⟩⟩, ⟨"sibling-1", ⟨⟩⟩⟩⟩, ⟨"uncle", ⟨⟨"cousin-0", ⟨⟩⟩, ⟨"cousin-1", ⟨⟩⟩⟩⟩⟩⟩ From_pov "x"
"Errors if target does not exist in a singleton tree"           ! ⟨"x", ⟨⟩⟩ 0∘From_pov⎊1 "nonexistent"
"Errors if target does not exist in a large tree"               ! ⟨"parent", ⟨⟨"x", ⟨⟨"kid-0", ⟨⟩⟩, ⟨"kid-1", ⟨⟩⟩⟩⟩, ⟨"sibling-0", ⟨⟩⟩, ⟨"sibling-1", ⟨⟩⟩⟩⟩ 0∘From_pov⎊1 "nonexistent"
"Can find path to parent"                                       ! ⟨"x", "parent"⟩ ≡ ⟨"parent", ⟨⟨"x", ⟨⟩⟩, ⟨"sibling", ⟨⟩⟩⟩⟩ Path_to ⟨"x", "parent"⟩
"Can find path to sibling"                                      ! ⟨"x", "parent", "b"⟩ ≡ ⟨"parent", ⟨⟨"a", ⟨⟩⟩, ⟨"x", ⟨⟩⟩, ⟨"b", ⟨⟩⟩, ⟨"c", ⟨⟩⟩⟩⟩ Path_to ⟨"x", "b"⟩
"Can find path to cousin"                                       ! ⟨"x", "parent", "grandparent", "uncle", "cousin-1"⟩ ≡ ⟨"grandparent", ⟨⟨"parent", ⟨⟨"x", ⟨⟨"kid-0", ⟨⟩⟩, ⟨"kid-1", ⟨⟩⟩⟩⟩, ⟨"sibling-0", ⟨⟩⟩, ⟨"sibling-1", ⟨⟩⟩⟩⟩, ⟨"uncle", ⟨⟨"cousin-0", ⟨⟩⟩, ⟨"cousin-1", ⟨⟩⟩⟩⟩⟩⟩ Path_to ⟨"x", "cousin-1"⟩
"Can find path not involving root"                              ! ⟨"x", "parent", "sibling-1"⟩ ≡ ⟨"grandparent", ⟨⟨"parent", ⟨⟨"x", ⟨⟩⟩, ⟨"sibling-0", ⟨⟩⟩, ⟨"sibling-1", ⟨⟩⟩⟩⟩⟩⟩ Path_to ⟨"x", "sibling-1"⟩
"Can find path from nodes other than x"                         ! ⟨"a", "parent", "c"⟩ ≡ ⟨"parent", ⟨⟨"a", ⟨⟩⟩, ⟨"x", ⟨⟩⟩, ⟨"b", ⟨⟩⟩, ⟨"c", ⟨⟩⟩⟩⟩ Path_to ⟨"a", "c"⟩
"Errors if destination does not exist"                          ! ⟨"parent", ⟨⟨"x", ⟨⟨"kid-0", ⟨⟩⟩, ⟨"kid-1", ⟨⟩⟩⟩⟩, ⟨"sibling-0", ⟨⟩⟩, ⟨"sibling-1", ⟨⟩⟩⟩⟩ 0∘Path_to⎊1 ⟨"x", "nonexistent"⟩
"Errors if source does not exist"                               ! ⟨"parent", ⟨⟨"x", ⟨⟨"kid-0", ⟨⟩⟩, ⟨"kid-1", ⟨⟩⟩⟩⟩, ⟨"sibling-0", ⟨⟩⟩, ⟨"sibling-1", ⟨⟩⟩⟩⟩ 0∘Path_to⎊1 ⟨"nonexistent", "x"⟩

•Out "All tests passed"
