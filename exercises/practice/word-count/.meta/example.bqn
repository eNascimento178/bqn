Lower ← {𝕩+32×(𝕩≥'A')∧𝕩≤'Z'}

Count_words ⇐ {
  text ← Lower 𝕩
  in ← text∊('a'+↕26)∾('0'+↕10)∾"'"
  words ← (¯1+in×+`in>»in)⊔text
  words ↩ {𝕩/˜(∨`∧∨`⌾⌽)'''≠𝕩}¨words         # quotes are not part of a word
  words ↩ (0<≠¨words)/words
  unique ← ∧⍷words
  unique⋈¨+´˘unique≡⌜words
}
