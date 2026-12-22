Minutes ← {𝕊 h‿m: 1440|m+60×h}
Two ← {'0'+(⌊𝕩÷10)‿(10|𝕩)}
Show ← {∾⟨Two ⌊𝕩÷60, ":", Two 60|𝕩⟩}∘(1440⊸|)

Create ⇐ Show∘Minutes
Add ⇐ {Show 𝕩+Minutes 𝕨}
Subtract ⇐ {Show 𝕩-˜Minutes 𝕨}
Equal ⇐ =○Minutes
