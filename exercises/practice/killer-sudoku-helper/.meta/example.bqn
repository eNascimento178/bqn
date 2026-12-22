digits ← 1+↕9
subsets ← {𝕩/digits}¨<˘2|⌊(↕2⋆9)÷⌜2⋆↕9     # every set of different digits

Combinations ⇐ {𝕊 sum‿size‿exclude:
  ∧{(size=≠𝕩)∧(sum=+´𝕩)∧¬∨´𝕩∊exclude}¨⊸/subsets
}
