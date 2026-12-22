ranks ← "2"‿"3"‿"4"‿"5"‿"6"‿"7"‿"8"‿"9"‿"10"‿"J"‿"Q"‿"K"‿"A"
Split ← {s ← ' '≠𝕩 ⋄ (¯1+s×+`s>»s)⊔𝕩}

# A list of numbers that sorts like the hand: the category, then the ranks that break ties
Key ← {
  cards ← Split 𝕩
  r ← ∨2+ranks⊐¯1↓¨cards
  r ↩ {𝕩≡14‿5‿4‿3‿2 ? 5‿4‿3‿2‿1 ; 𝕩} r     # the ace is low in A 2 3 4 5
  flush ← 1=≠⍷¯1⊑¨cards
  straight ← (5=≠⍷r)∧4=(⊑r)-¯1⊑r
  values ← ⍷r ⋄ counts ← +´˘values=⌜r
  order ← ⍒counts                          # most often first, then the highest
  pattern ← order⊏counts
  category ← ⊑/⟨
    straight∧flush, pattern≡4‿1, pattern≡3‿2, flush, straight
    pattern≡3‿1‿1, pattern≡2‿2‿1, pattern≡2‿1‿1‿1, 1
  ⟩
  (8-category)∾pattern/order⊏values
}

Best_hands ⇐ {keys ← Key¨𝕩 ⋄ (keys≡¨<⊑∨keys)/𝕩}
