Split_name ⇐ {
  letters ← 𝕩 ≠ ' '
  (¯1 + letters × +` letters > »letters) ⊔ 𝕩
}

Initials ⇐ {1 ↓ ∾ {⟨' ', ⊑𝕩, '.'⟩}¨ Split_name 𝕩}

Couple ⇐ {(Initials 𝕨) ∾ " + " ∾ Initials 𝕩}

Friends ⇐ {2 ↓ ∾ ", "⊸∾¨ 𝕩}
