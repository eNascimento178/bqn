Find_fewest_coins ⇐ {coins 𝕊 target:
  "target can't be negative" ! target≥0
  # best: the fewest coins for each amount so far, or @ if there is no way
  Next ← {𝕊 best:
    t ← ≠best
    ways ← (@⊸≢¨)⊸/ {𝕩≤t ? {𝕩≡@ ? @ ; 𝕩∾c} (t-c←𝕩)⊑best ; @}¨ coins
    best ∾ <{0=≠𝕩 ? @ ; (⊑⍋≠¨𝕩)⊑𝕩} ways
  }
  result ← target⊑(Next⍟target) ⟨⟨⟩⟩
  "can't make target with given coins" ! result≢@
  ∧result
}
