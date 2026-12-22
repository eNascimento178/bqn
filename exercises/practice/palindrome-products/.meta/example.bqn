# Every palindrome from lo to hi, smallest first
Palindromes ← {lo 𝕊 hi:
  Mirror ← {𝕨 𝕊 half: •ParseFloat (•Fmt half)∾⌽𝕨↑•Fmt half}
  all ← ∾{l ← ⌈𝕩÷2 ⋄ (⌊𝕩÷2) Mirror¨(10⋆l-1)+↕(9×10⋆l-1)}¨1+↕≠•Fmt hi
  ∧((lo≤all)∧all≤hi)/all
}

# Pairs of factors from min to max, the smaller first
Factors ← {min‿max 𝕊 p:
  a ← (min⌈⌈p÷max)+↕0⌈1+(max⌊⌊√p)-min⌈⌈p÷max
  a ↩ (0=a|p)/a
  a⋈¨p÷a
}

# The first palindrome that has factors
Find ← {range 𝕊 palindromes:
  i ← 0
  {𝕊: i +↩ 1} •_while_ {𝕊: i≥≠palindromes ? 0 ; 0=≠range Factors i⊑palindromes} @
  {𝕩=≠palindromes ? ⟨@, ⟨⟩⟩ ; p ← 𝕩⊑palindromes ⋄ ⟨p, range Factors p⟩} i
}

Smallest ⇐ {min 𝕊 max: "min must be <= max" ! min≤max ⋄ min‿max Find (min×min) Palindromes max×max}
Largest ⇐ {min 𝕊 max: "min must be <= max" ! min≤max ⋄ min‿max Find ⌽(min×min) Palindromes max×max}
