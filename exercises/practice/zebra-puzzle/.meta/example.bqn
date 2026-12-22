# Each kind of thing is a permutation: the house, from 0, of each of its five values
colors ← "red"‿"green"‿"ivory"‿"yellow"‿"blue"
nations ← "Englishman"‿"Spaniard"‿"Ukrainian"‿"Norwegian"‿"Japanese"
drinks ← "coffee"‿"tea"‿"milk"‿"orange juice"‿"water"
hobbies ← "dancing"‿"painting"‿"reading"‿"football"‿"chess"
pets ← "dog"‿"snails"‿"fox"‿"horse"‿"zebra"

perms ← (∧´∘∊¨)⊸/⥊↕5‿5‿5‿5‿5
Next ← 1=|∘-
Cat ← {∾⟨⟨⟩⟩∾𝕩}

solution ← ⊑Cat{𝕊 c:                       # green is right of ivory
  Cat{𝕊 n:                                 # English in red; Norwegian first, next to blue
    Cat{𝕊 d:                               # coffee in green; Ukrainian tea; milk in the middle
      Cat{𝕊 h:                             # painter in yellow; football and orange juice; Japanese chess
        {⟨n, d, 𝕩⟩}¨{𝕊 p: ((⊑p)=1⊑n)∧((1⊑p)=⊑h)∧((2⊑h)Next 2⊑p)∧(1⊑h)Next 3⊑p}¨⊸/perms
      }¨{𝕊 h: ((1⊑h)=3⊑c)∧((3⊑h)=3⊑d)∧(4⊑h)=4⊑n}¨⊸/perms
    }¨{𝕊 d: ((⊑d)=1⊑c)∧((1⊑d)=2⊑n)∧2=2⊑d}¨⊸/perms
  }¨{𝕊 n: ((⊑n)=⊑c)∧(0=3⊑n)∧(3⊑n)Next 4⊑c}¨⊸/perms
}¨{𝕊 c: (1⊑c)=1+2⊑c}¨⊸/perms

Owner ← {n‿d‿p ← solution ⋄ (⊑n⊐𝕩)⊑nations}
Drinks_water ⇐ {𝕊·: Owner 4⊑1⊑solution}
Owns_zebra ⇐ {𝕊·: Owner 4⊑2⊑solution}
