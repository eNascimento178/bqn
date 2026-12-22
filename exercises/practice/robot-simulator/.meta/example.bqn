directions ← "north"‿"east"‿"south"‿"west"
steps ← ⟨0‿1, 1‿0, 0‿¯1, ¯1‿0⟩

Create ⇐ ⊢

Move ⇐ {robot 𝕊 instructions:
  Step ← {c 𝕊 p‿d:
    i ← ⊑directions⊐<d
    turn ← (c='R')-c='L'
    ⟨p+(c='A')×i⊑steps, (4|i+turn)⊑directions⟩
  }
  robot Step´ ⌽instructions
}
