Raise_top ⇐ {𝕨⊸+⌾⊑ 𝕩}

Flip_top ⇐ {⌽⌾(𝕨⊸↑) 𝕩}

Double_low ⇐ {limit 𝕊 deck:
  low ← deck < limit
  2⊸×⌾(low⊸/) deck
}

Hide_cards ⇐ {0¨⌾(𝕨⊸⊏) 𝕩}
