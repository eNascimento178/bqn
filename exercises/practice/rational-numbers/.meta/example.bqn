Gcd ← {𝕨 𝕊 0: 𝕨 ; 𝕩 𝕊 𝕩|𝕨}
Reduce ⇐ {𝕊 a‿b: (×b)×a‿b÷a Gcd○| b}

Add ⇐ {a‿b 𝕊 c‿d: Reduce ⟨(a×d)+c×b, b×d⟩}
Sub ⇐ {𝕨 Add ¯1‿1×𝕩}
Mul ⇐ {Reduce 𝕨×𝕩}
Div ⇐ {𝕨 Mul ⌽𝕩}
Abs ⇐ {Reduce |𝕩}
Exprational ⇐ {r 𝕊 n: Reduce (⌽⍟(n<0) r)⋆|n}
Expreal ⇐ {x 𝕊 a‿b: x⋆a÷b}
