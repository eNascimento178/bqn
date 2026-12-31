Valid ← {(∧´0<𝕩)∧(+´𝕩)≥2×⌈´𝕩}
Kinds ← ≠∘⍷                            # the number of different lengths
Equilateral ⇐ Valid∧1=Kinds
Isosceles ⇐ Valid∧2≥Kinds
Scalene ⇐ Valid∧3=Kinds
