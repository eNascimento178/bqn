In ← {(≠𝕨)≤≠𝕩 ? ∨´𝕨⍷𝕩 ; 0}                 # is 𝕨 a part of 𝕩?

Sublist ⇐ {
  𝕨≡𝕩 ? "equal" ;
  𝕨 In 𝕩 ? "sublist" ;
  𝕩 In 𝕨 ? "superlist" ;
  "unequal"
}
