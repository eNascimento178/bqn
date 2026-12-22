⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Nucleotide_counts⟩ ← •Import "nucleotide_count.bqn"

suite ⇐ ⟨
  {
    description ⇐ "empty strand"
    Test ⇐ {𝕊 ·: 0‿0‿0‿0 assert.ShouldEqual Nucleotide_counts ""}
  }
  {
    description ⇐ "can count one nucleotide in single-character input"
    Test ⇐ {𝕊 ·: 0‿0‿1‿0 assert.ShouldEqual Nucleotide_counts "G"}
  }
  {
    description ⇐ "strand with repeated nucleotide"
    Test ⇐ {𝕊 ·: 0‿0‿7‿0 assert.ShouldEqual Nucleotide_counts "GGGGGGG"}
  }
  {
    description ⇐ "strand with multiple nucleotides"
    Test ⇐ {𝕊 ·: 20‿12‿17‿21 assert.ShouldEqual Nucleotide_counts "AGCTTTTCATTCTGACTGCAACGGGCAATATGTCTCTGTGTGGATTAAAAAAAGAGTGTCTGATAGCAGC"}
  }
  {
    description ⇐ "strand with invalid nucleotides"
    Test ⇐ {𝕊 ·: Nucleotide_counts assert._shouldFailWith_ "Invalid nucleotide in strand" "AGXXACT"}
  }
⟩
