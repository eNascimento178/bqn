⟨Distance⟩ ← •Import "hamming.bqn"

⟨
  {
    description ⇐ "empty strands"
    Test ⇐ {𝕊 t: 0 t.Equal "" Distance ""}
  }
  {
    description ⇐ "single letter identical strands"
    Test ⇐ {𝕊 t: 0 t.Equal "A" Distance "A"}
  }
  {
    description ⇐ "single letter different strands"
    Test ⇐ {𝕊 t: 1 t.Equal "G" Distance "T"}
  }
  {
    description ⇐ "long identical strands"
    args ⇐ {strand1 ⇐ "GGACTGAAATCTG", strand2 ⇐ "GGACTGAAATCTG"}
    Test ⇐ {𝕊 t: 0 t.Equal args.strand1 Distance args.strand2}
  }
  {
    description ⇐ "long different strands"
    args ⇐ {strand1 ⇐ "GGACGGATTCTG", strand2 ⇐ "AGGACGGATTCT"}
    Test ⇐ {𝕊 t: 9 t.Equal args.strand1 Distance args.strand2}
  }
  {
    description ⇐ "disallow first strand longer"
    error ⇐ 1
    Test ⇐ {𝕊 t: "AATG" Distance "AAA"}
  }
  {
    description ⇐ "disallow second strand longer"
    error ⇐ 1
    Test ⇐ {𝕊 t: "ATA" Distance "AGTG"}
  }
  {
    description ⇐ "disallow empty first strand"
    error ⇐ 1
    Test ⇐ {𝕊 t: "" Distance "G"}
  }
  {
    description ⇐ "disallow empty second strand"
    error ⇐ 1
    Test ⇐ {𝕊 t: "G" Distance ""}
  }
⟩
