Find_sequence ⇐ {start 𝕊 prisms:
  x‿y‿angle ← start
  ids‿px‿py‿turns ← <˘⍉>⟨0‿0‿0‿0⟩∾prisms  # one list for each field
  ids‿px‿py‿turns ↩ 1↓¨ids‿px‿py‿turns
  sequence ← ⟨⟩ ⋄ last ← ¯1 ⋄ more ← 1
  Next ← {𝕊:
    r ← angle×π÷180
    dx‿dy ← ⟨•math.Cos r, •math.Sin r⟩
    along ← ((px-x)×dx)+(py-y)×dy          # distance along the beam
    off ← |((px-x)×dy)-(py-y)×dx           # distance from the beam
    hit ← (along>0)∧(off<1e¯3×1⌈along)∧last≠↕≠ids
    {
      ∨´hit ?
        i ← ⊑(hit/↕≠ids)⊏˜⊑⍋hit/along
        x ↩ i⊑px ⋄ y ↩ i⊑py ⋄ angle +↩ i⊑turns
        sequence ∾↩ i⊑ids ⋄ last ↩ i ;
      more ↩ 0
    }
  }
  Next•_while_{𝕊: more} @
  sequence
}
