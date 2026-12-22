# The groups of 7 bits, the highest first, with the high bit set on all but the last
One ← {
  groups ← ⌽{𝕩<128 ? ⋈𝕩 ; (128|𝕩)∾𝕊⌊𝕩÷128} 𝕩
  groups+128×(↕≠groups)<¯1+≠groups
}
Encode ⇐ {∾One¨𝕩}

Decode ⇐ {
  "incomplete sequence" ! 128>¯1⊑𝕩
  numbers ← (+`»128>𝕩)⊔𝕩                    # a byte below 128 ends a number
  {0 {𝕨+128×𝕩}´ ⌽128|𝕩}¨numbers
}
