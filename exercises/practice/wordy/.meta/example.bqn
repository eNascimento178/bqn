Split ← {s ← ' '≠𝕩 ⋄ (¯1+s×+`s>»s)⊔𝕩}
IsNumber ← {d ← ('-'=⊑𝕩)↓𝕩 ⋄ (0<≠d)∧∧´d∊'0'+↕10}
operations ← "plus"‿"minus"‿"multiplied"‿"divided"

Answer ⇐ {
  "unknown operation" ! ("What is"≡7↑𝕩)∧"?"≡¯1↑𝕩
  words ← (¬"by"⊸≡¨)⊸/Split ¯1↓7↓𝕩       # multiplied by, divided by
  "unknown operation" ! ∧´(IsNumber¨words)∨words∊operations
  "syntax error" ! 1=2|≠words
  numbers ← (2|1+↕≠words)/words
  ops ← (2|↕≠words)/words
  "syntax error" ! (∧´IsNumber¨numbers)∧∧´ops∊operations
  Apply ← {o‿n 𝕊 r: r (⊑operations⊐<o)◶⟨+,-,×,÷⟩ •ParseFloat n}
  (•ParseFloat ⊑numbers) Apply´ ⌽ops⋈¨1↓numbers
}
