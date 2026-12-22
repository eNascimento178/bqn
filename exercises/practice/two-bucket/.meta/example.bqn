Measure ⇐ {𝕊 one‿two‿goal‿start:
  sizes ← one‿two
  s ← start≡"two"                          # the bucket filled first
  # the states that can't be reached: the first bucket empty and the other full
  Allowed ← {¬((s⊑𝕩)=0)∧((¬s)⊑𝕩)=(¬s)⊑sizes}
  Next ← {𝕊 a‿b:
    ab ← a⌊two-b ⋄ ba ← b⌊one-a            # what pouring moves
    ⟨one‿b, a‿two, 0‿b, a‿0, (a-ab)‿(b+ab), (a+ba)‿(b-ba)⟩
  }
  Has ← {∨´goal=𝕩}
  Found ← ∨´Has¨
  seen ← frontier ← ⟨sizes×s=0‿1⟩ ⋄ moves ← 1
  {𝕊:
    next ← ⍷Allowed¨⊸/∾Next¨frontier
    next ↩ (¬next∊seen)/next
    "impossible" ! 0<≠next
    seen ∾↩ next ⋄ frontier ↩ next ⋄ moves +↩ 1
  } •_while_ {𝕊: ¬Found frontier} @
  a‿b ← ⊑Has¨⊸/frontier
  {a=goal ? ⟨moves, "one", b⟩ ; ⟨moves, "two", a⟩}
}
