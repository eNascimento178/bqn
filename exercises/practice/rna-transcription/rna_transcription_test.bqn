⟨assert⟩ ← •Import "../../unittest.bqn"
⟨To_rna⟩ ← •Import "rna_transcription.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Empty RNA sequence"
    Test ⇐ {𝕊 ·: "" assert.ShouldEqual To_rna ""}
  }
  {
    description ⇐ "RNA complement of cytosine is guanine"
    Test ⇐ {𝕊 ·: "G" assert.ShouldEqual To_rna "C"}
  }
  {
    description ⇐ "RNA complement of guanine is cytosine"
    Test ⇐ {𝕊 ·: "C" assert.ShouldEqual To_rna "G"}
  }
  {
    description ⇐ "RNA complement of thymine is adenine"
    Test ⇐ {𝕊 ·: "A" assert.ShouldEqual To_rna "T"}
  }
  {
    description ⇐ "RNA complement of adenine is uracil"
    Test ⇐ {𝕊 ·: "U" assert.ShouldEqual To_rna "A"}
  }
  {
    description ⇐ "RNA complement"
    Test ⇐ {𝕊 ·: "UGCACCAGAAUU" assert.ShouldEqual To_rna "ACGTGGTCTTAA"}
  }
⟩
