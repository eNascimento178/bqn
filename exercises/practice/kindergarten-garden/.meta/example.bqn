students ← "Alice"‿"Bob"‿"Charlie"‿"David"‿"Eve"‿"Fred"‿"Ginny"‿"Harriet"‿"Ileana"‿"Joseph"‿"Kincaid"‿"Larry"
names ← "grass"‿"clover"‿"radishes"‿"violets"
Split ← {𝕨 𝕊 text: s ← 𝕨≠text ⋄ (¯1+s×+`s>»s)⊔text}

Plants ⇐ {diagram 𝕊 student:
  columns ← (2×⊑students⊐<student)+↕2
  ("GCRV"⊐∾columns⊸⊏¨(@+10) Split diagram)⊏names
}
