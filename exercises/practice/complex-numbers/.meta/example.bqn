Z ← 2↑⥊                                    # a real number a becomes a‿0

Real ⇐ ⊑Z
Imaginary ⇐ 1⊑Z
Add ⇐ +○Z
Sub ⇐ -○Z
Mul ⇐ {a‿b 𝕊 c‿d: ⟨(a×c)-b×d, (a×d)+b×c⟩}○Z
Conjugate ⇐ 1‿¯1×Z
Abs ⇐ √∘(+´×˜)Z
Div ⇐ {(𝕨 Mul Conjugate 𝕩)÷+´×˜Z 𝕩}
Exp ⇐ {a‿b: (⋆a)×⟨•math.Cos b, •math.Sin b⟩}∘Z
