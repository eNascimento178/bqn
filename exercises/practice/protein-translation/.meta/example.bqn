table ← ⟨
  "AUG"‿"Methionine"
  "UUU"‿"Phenylalanine" ⋄ "UUC"‿"Phenylalanine"
  "UUA"‿"Leucine" ⋄ "UUG"‿"Leucine"
  "UCU"‿"Serine" ⋄ "UCC"‿"Serine" ⋄ "UCA"‿"Serine" ⋄ "UCG"‿"Serine"
  "UAU"‿"Tyrosine" ⋄ "UAC"‿"Tyrosine"
  "UGU"‿"Cysteine" ⋄ "UGC"‿"Cysteine"
  "UGG"‿"Tryptophan"
  "UAA"‿"STOP" ⋄ "UAG"‿"STOP" ⋄ "UGA"‿"STOP"
⟩
codons‿names ← <˘⍉>table

Codon ← {"Invalid codon" ! (≠codons)>i←⊑codons⊐<𝕩 ⋄ i⊑names}

Proteins ⇐ {
  0=≠𝕩 ? ⟨⟩ ;
  "STOP"≡Codon 3↑𝕩 ? ⟨⟩ ;
  ⟨Codon 3↑𝕩⟩∾Proteins 3↓𝕩
}
