letters ← 'a'+↕26
Lower ← {𝕩+32×(𝕩≥'A')∧𝕩≤'Z'}
Swap ← {l ← 𝕩∊letters ⋄ ('z'-(l/𝕩)-'a')⌾(l⊸/) 𝕩}
Decode ⇐ Swap ∊⟜(letters∾'0'+↕10)⊸/∘Lower
Encode ⇐ {1↓∾' '⊸∾¨(⌊5÷˜↕≠𝕩)⊔𝕩}∘Decode
