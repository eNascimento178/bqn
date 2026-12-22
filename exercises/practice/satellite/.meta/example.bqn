# A tree is ⟨⟩, or value‿left‿right
Build ← {
  pre 𝕊 in: 0=≠pre ? ⟨⟩ ;
  pre 𝕊 in:
    i ← ⊑in⊐⊑pre                           # the root splits the inorder list
    ⟨⊑pre, (1↓(1+i)↑pre) Build i↑in, ((1+i)↓pre) Build (1+i)↓in⟩
}

Tree_from_traversals ⇐ {pre 𝕊 in:
  "traversals must have the same length" ! pre≡○≠in
  "traversals must have the same elements" ! pre≡○∧in
  "traversals must contain unique items" ! ∧´∊pre
  pre Build in
}
