⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Proteins⟩ ← •Import "protein_translation.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Empty RNA sequence results in no proteins"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Proteins ""}
  }
  {
    description ⇐ "Methionine RNA sequence"
    Test ⇐ {𝕊 ·: ⟨"Methionine"⟩ assert.ShouldEqual Proteins "AUG"}
  }
  {
    description ⇐ "Phenylalanine RNA sequence 1"
    Test ⇐ {𝕊 ·: ⟨"Phenylalanine"⟩ assert.ShouldEqual Proteins "UUU"}
  }
  {
    description ⇐ "Phenylalanine RNA sequence 2"
    Test ⇐ {𝕊 ·: ⟨"Phenylalanine"⟩ assert.ShouldEqual Proteins "UUC"}
  }
  {
    description ⇐ "Leucine RNA sequence 1"
    Test ⇐ {𝕊 ·: ⟨"Leucine"⟩ assert.ShouldEqual Proteins "UUA"}
  }
  {
    description ⇐ "Leucine RNA sequence 2"
    Test ⇐ {𝕊 ·: ⟨"Leucine"⟩ assert.ShouldEqual Proteins "UUG"}
  }
  {
    description ⇐ "Serine RNA sequence 1"
    Test ⇐ {𝕊 ·: ⟨"Serine"⟩ assert.ShouldEqual Proteins "UCU"}
  }
  {
    description ⇐ "Serine RNA sequence 2"
    Test ⇐ {𝕊 ·: ⟨"Serine"⟩ assert.ShouldEqual Proteins "UCC"}
  }
  {
    description ⇐ "Serine RNA sequence 3"
    Test ⇐ {𝕊 ·: ⟨"Serine"⟩ assert.ShouldEqual Proteins "UCA"}
  }
  {
    description ⇐ "Serine RNA sequence 4"
    Test ⇐ {𝕊 ·: ⟨"Serine"⟩ assert.ShouldEqual Proteins "UCG"}
  }
  {
    description ⇐ "Tyrosine RNA sequence 1"
    Test ⇐ {𝕊 ·: ⟨"Tyrosine"⟩ assert.ShouldEqual Proteins "UAU"}
  }
  {
    description ⇐ "Tyrosine RNA sequence 2"
    Test ⇐ {𝕊 ·: ⟨"Tyrosine"⟩ assert.ShouldEqual Proteins "UAC"}
  }
  {
    description ⇐ "Cysteine RNA sequence 1"
    Test ⇐ {𝕊 ·: ⟨"Cysteine"⟩ assert.ShouldEqual Proteins "UGU"}
  }
  {
    description ⇐ "Cysteine RNA sequence 2"
    Test ⇐ {𝕊 ·: ⟨"Cysteine"⟩ assert.ShouldEqual Proteins "UGC"}
  }
  {
    description ⇐ "Tryptophan RNA sequence"
    Test ⇐ {𝕊 ·: ⟨"Tryptophan"⟩ assert.ShouldEqual Proteins "UGG"}
  }
  {
    description ⇐ "STOP codon RNA sequence 1"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Proteins "UAA"}
  }
  {
    description ⇐ "STOP codon RNA sequence 2"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Proteins "UAG"}
  }
  {
    description ⇐ "STOP codon RNA sequence 3"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Proteins "UGA"}
  }
  {
    description ⇐ "Sequence of two protein codons translates into proteins"
    Test ⇐ {𝕊 ·: ⟨"Phenylalanine", "Phenylalanine"⟩ assert.ShouldEqual Proteins "UUUUUU"}
  }
  {
    description ⇐ "Sequence of two different protein codons translates into proteins"
    Test ⇐ {𝕊 ·: ⟨"Leucine", "Leucine"⟩ assert.ShouldEqual Proteins "UUAUUG"}
  }
  {
    description ⇐ "Translate RNA strand into correct protein list"
    Test ⇐ {𝕊 ·: ⟨"Methionine", "Phenylalanine", "Tryptophan"⟩ assert.ShouldEqual Proteins "AUGUUUUGG"}
  }
  {
    description ⇐ "Translation stops if STOP codon at beginning of sequence"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Proteins "UAGUGG"}
  }
  {
    description ⇐ "Translation stops if STOP codon at end of two-codon sequence"
    Test ⇐ {𝕊 ·: ⟨"Tryptophan"⟩ assert.ShouldEqual Proteins "UGGUAG"}
  }
  {
    description ⇐ "Translation stops if STOP codon at end of three-codon sequence"
    Test ⇐ {𝕊 ·: ⟨"Methionine", "Phenylalanine"⟩ assert.ShouldEqual Proteins "AUGUUUUAA"}
  }
  {
    description ⇐ "Translation stops if STOP codon in middle of three-codon sequence"
    Test ⇐ {𝕊 ·: ⟨"Tryptophan"⟩ assert.ShouldEqual Proteins "UGGUAGUGG"}
  }
  {
    description ⇐ "Translation stops if STOP codon in middle of six-codon sequence"
    Test ⇐ {𝕊 ·: ⟨"Tryptophan", "Cysteine", "Tyrosine"⟩ assert.ShouldEqual Proteins "UGGUGUUAUUAAUGGUUU"}
  }
  {
    description ⇐ "Sequence of two non-STOP codons does not translate to a STOP codon"
    Test ⇐ {𝕊 ·: ⟨"Methionine", "Methionine"⟩ assert.ShouldEqual Proteins "AUGAUG"}
  }
  {
    description ⇐ "Unknown amino acids, not part of a codon, can't translate"
    Test ⇐ {𝕊 ·: Proteins assert._shouldFailWith_ "Invalid codon" "XYZ"}
  }
  {
    description ⇐ "Incomplete RNA sequence can't translate"
    Test ⇐ {𝕊 ·: Proteins assert._shouldFailWith_ "Invalid codon" "AUGU"}
  }
  {
    description ⇐ "Incomplete RNA sequence can translate if valid until a STOP codon"
    Test ⇐ {𝕊 ·: ⟨"Phenylalanine", "Phenylalanine"⟩ assert.ShouldEqual Proteins "UUCUUCUAAUGGU"}
  }
⟩
