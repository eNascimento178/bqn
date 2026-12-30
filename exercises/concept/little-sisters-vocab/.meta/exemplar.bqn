Word_lengths ⇐ {≠¨ 𝕩}

Mirror_words ⇐ {⌽¨ 𝕩}

Add_prefix ⇐ {prefix 𝕊 words: {prefix ∾ 𝕩}¨ words}

Join_words ⇐ {𝕨 ∾¨ 𝕩}

Times_table ⇐ {
  numbers ← 1 + ↕𝕩
  numbers ×⌜ numbers
}
