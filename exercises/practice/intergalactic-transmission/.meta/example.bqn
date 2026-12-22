Bits ← {2|⌊𝕩÷2⋆⌽↕8}                       # the highest bit first
Number ← {+´𝕩×2⋆⌽↕≠𝕩}
Chunks ← {n 𝕊 bits: (⌊n÷˜↕≠bits)⊔bits}

Transmit_sequence ⇐ {
  stream ← ∾⟨⟨⟩⟩∾Bits¨𝕩
  {(2×Number 𝕩)+2|+´𝕩}¨ 7 Chunks stream∾(7|-≠stream)⥊0
}

Decode_message ⇐ {
  stream ← ∾⟨⟨⟩⟩∾{"wrong parity" ! 0=2|+´byte←Bits 𝕩 ⋄ 7↑byte}¨𝕩
  Number¨ 8 Chunks (8×⌊8÷˜≠stream)↑stream
}
