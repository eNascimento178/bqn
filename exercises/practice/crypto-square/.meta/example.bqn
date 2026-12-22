Lower ← {𝕩+32×(𝕩≥'A')∧𝕩≤'Z'}
Normalize ← ∊⟜(('a'+↕26)∾'0'+↕10)⊸/ Lower

Square ← {
  0=≠𝕩 ? "" ;
  c ← ⌈√≠𝕩
  r ← ⌈c÷˜≠𝕩
  1↓∾' '⊸∾¨<˘⍉r‿c⥊(r×c)↑𝕩
}

Ciphertext ⇐ Square Normalize
