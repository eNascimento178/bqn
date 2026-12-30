Remove_duplicates ⇐ {⍷ 𝕩}

Add_tracks ⇐ {⍷ 𝕨 ∾ 𝕩}

Common_tracks ⇐ {(𝕨 ∊ 𝕩) / 𝕨}

Special_tracks ⇐ {(¬ 𝕨 ∊ 𝕩) / 𝕨}

Same_tracks ⇐ {𝕨 ≡○(∧⍷) 𝕩}
