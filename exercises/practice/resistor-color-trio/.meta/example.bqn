colors ← "black"‿"brown"‿"red"‿"orange"‿"yellow"‿"green"‿"blue"‿"violet"‿"grey"‿"white"
units ← "ohms"‿"kiloohms"‿"megaohms"‿"gigaohms"

Label ⇐ {
  a‿b‿zeros ← colors⊐3↑𝕩
  ohms ← (b+10×a)×10⋆zeros
  k ← (ohms>0)×+´∧`0=(1000⋆1+↕3)|ohms     # how many times 1000 divides it
  ⟨ohms÷1000⋆k, k⊑units⟩
}
