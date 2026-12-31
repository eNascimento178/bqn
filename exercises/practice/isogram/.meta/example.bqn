Lower ← {𝕩+32×1="A["⍋𝕩}
Letters ← {(1="a{"⍋𝕩)/𝕩}
Is_isogram ⇐ {∧´∊Letters Lower 𝕩}
