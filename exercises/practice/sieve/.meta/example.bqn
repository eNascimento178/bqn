Primes ⇐ {𝕊 limit:
  marks ← 0‿0∾(limit-1)⥊1                  # 1 for each number not crossed out yet
  Cross ← {𝕊 p:
    multiples ← (p×p)+p×↕1+⌊(limit-p×p)÷p
    {p⊑marks ? marks ↩ 0¨⌾(multiples⊸⊏) marks ; @}
    p+1
  }
  Cross •_while_ {limit≥𝕩×𝕩} 2
  /marks
}
