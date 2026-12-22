days ← "first"‿"second"‿"third"‿"fourth"‿"fifth"‿"sixth"‿"seventh"‿"eighth"‿"ninth"‿"tenth"‿"eleventh"‿"twelfth"
gifts ← ⟨
  "a Partridge in a Pear Tree", "two Turtle Doves", "three French Hens", "four Calling Birds"
  "five Gold Rings", "six Geese-a-Laying", "seven Swans-a-Swimming", "eight Maids-a-Milking"
  "nine Ladies Dancing", "ten Lords-a-Leaping", "eleven Pipers Piping", "twelve Drummers Drumming"
⟩

Verse ← {
  list ← ⌽(1+𝕩)↑gifts
  list ↩ {"and "∾𝕩}⌾(¯1⊸⊑)⍟(𝕩>0) list
  ∾⟨"On the ", 𝕩⊑days, " day of Christmas my true love gave to me: ", 2↓∾", "⊸∾¨list, "."⟩
}

Recite ⇐ {start 𝕊 end: Verse¨(start-1)+↕1+end-start}
