Happy_birthday ⇐ {name 𝕊 age: ∾ ⟨"Happy birthday ", name, "! You are now ", •Fmt age, " years old!"⟩}

Table_label ⇐ {"Table " ∾ ¯2 ↑ "0" ∾ •Fmt 𝕩}

Read_age ⇐ {•ParseFloat 𝕩}

Guest_line ⇐ {(10 ↑ 𝕨) ∾ ¯3 ↑ •Fmt 𝕩}
