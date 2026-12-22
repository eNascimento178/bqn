Degree_of_separation ⇐ {tree 𝕊 a‿b:
  people ← ⍷∾{𝕊 parent‿children: ⟨parent⟩∾children}¨tree
  # In a family, the parent and the children are all one step apart
  near ← ∨´{𝕊 parent‿children: f ← people∊⟨parent⟩∾children ⋄ f∧⌜f}¨tree
  goal ← ⊑people⊐<b
  Go ← {
    d 𝕊 reached: goal⊑reached ? d ;
    d 𝕊 reached: {𝕩≡reached ? @ ; (d+1) Go 𝕩} reached∨∨˝near∧reached
  }
  0 Go people≡¨<a
}
