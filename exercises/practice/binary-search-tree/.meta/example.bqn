# A tree is ⟨⟩, or data‿left‿right
Insert ← {
  v 𝕊 tree: 0=≠tree ? ⟨v, ⟨⟩, ⟨⟩⟩ ;
  v 𝕊 d‿l‿r: v≤d ? ⟨d, v 𝕊 l, r⟩ ;
  v 𝕊 d‿l‿r: ⟨d, l, v 𝕊 r⟩
}
Walk ← {0=≠𝕩 ? ⟨⟩ ; d‿l‿r ← 𝕩 ⋄ (Walk l)∾⟨d⟩∾Walk r}

Data ⇐ {⟨⟩ Insert´ ⌽𝕩}
Sorted_data ⇐ Walk∘Data
