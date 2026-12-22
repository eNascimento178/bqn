directions ← (0‿0⊸≢¨)⊸/⥊¯1+↕3‿3

Search ⇐ {grid 𝕊 words:
  g ← >grid
  starts ← ⥊↕≢g
  Inside ← {∧´{∧´(0≤𝕩)∧𝕩<≢g}¨𝕩}
  Find ← {𝕊 word:
    k ← ↕≠word
    At ← {s 𝕊 d: p ← s⊸+¨d⊸×¨k ⋄ Inside p ? word≡p⊑¨<g ; 0}
    i ← ⊑(⥊starts At⌜directions)⊐1
    {𝕩≥(≠starts)×≠directions ? ⟨⟩ ;
      s ← (⌊𝕩÷≠directions)⊑starts
      d ← ((≠directions)|𝕩)⊑directions
      1+⟨s, s+d×¯1+≠word⟩
    } i
  }
  Find¨words
}
