Lower ← {𝕩+32×(𝕩≥'A')∧𝕩≤'Z'}
Find_anagrams ⇐ {subject 𝕊 candidates:
  s ← Lower subject
  {c ← Lower 𝕩 ⋄ (c≢s)∧(∧c)≡∧s}¨⊸/ candidates
}
