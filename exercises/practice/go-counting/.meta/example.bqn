Near ← {𝕩∨(»𝕩)∨(«𝕩)∨(»˘𝕩)∨«˘𝕩}

Territory ⇐ {x‿y 𝕊 board:
  b ← >board
  "Invalid coordinate" ! (0≤x)∧(0≤y)∧(y<≠b)∧x<1⊑≢b
  empty ← b=' '
  Fill ← {n ← empty∧Near 𝕩 ⋄ Fill⍟(n≢𝕩) n}
  region ← Fill empty∧(y=↕≠b)∧⌜x=↕1⊑≢b
  colors ← ⍷(⥊(Near region)>empty)/⥊b
  owner ← {"B"≡𝕩 ? "BLACK" ; "W"≡𝕩 ? "WHITE" ; "NONE"} colors
  owner‿(∧⌽¨(⥊region)/⥊↕≢b)
}

Territories ⇐ {
  b ← >𝕩
  points ← ⌽¨(⥊b=' ')/⥊↕≢b
  owners ← ⊑¨points Territory¨<𝕩
  {∧(owners≡¨<𝕩)/points}¨"BLACK"‿"WHITE"‿"NONE"
}
