Split ← {𝕨 𝕊 text: s ← 𝕨≠text ⋄ (¯1+s×+`s>»s)⊔text}
Parse ← {>•ParseFloat¨¨' '⊸Split¨(@+10) Split 𝕩}

Row ⇐ {(𝕩-1)⊏Parse 𝕨}
Column ⇐ {(𝕩-1)⊏˘Parse 𝕨}
