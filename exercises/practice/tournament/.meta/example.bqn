Split ← {𝕨 𝕊 text: s ← 𝕨≠text ⋄ (¯1+s×+`s>»s)⊔text}
Line ← {∾⟨31↑⊑𝕩, 1↓∾{" | "∾¯2↑"  "∾•Fmt 𝕩}¨1↓𝕩⟩}
header ← ∾⟨31↑"Team", "| MP |  W |  D |  L |  P"⟩

Tally ⇐ {
  games ← ';' Split¨𝕩
  teams ← ⍷∾⟨⟨⟩⟩∾2↑¨games
  # wins, draws and losses of team 𝕩
  Count ← {𝕊 team:
    +´{𝕊 home‿away‿result:
      side ← (home≡team)-away≡team          # 1 at home, ¯1 away, 0 not playing
      r ← ⊑"win"‿"draw"‿"loss"⊐<result
      (side≠0)×(↕3)=1+side×r-1
    }¨⟨⟨"","","draw"⟩⟩∾games
  }
  rows ← {w‿d‿l ← Count 𝕩 ⋄ ⟨𝕩, w+d+l, w, d, l, d+3×w⟩}¨teams
  ⟨header⟩∾Line¨rows⊏˜⍋{⟨-¯1⊑𝕩, ⊑𝕩⟩}¨rows   # most points first, then by name
}
