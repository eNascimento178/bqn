⟨assert, RunTests⟩ ← •Import "../../unittest.bqn"
⟨Distance⟩ ← •Import "hamming.bqn"

RunTests ⟨
  {
    description ⇐ "empty strands"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual "" Distance ""}
  }
  {
    description ⇐ "single letter identical strands"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual "A" Distance "A"}
  }
  {
    description ⇐ "single letter different strands"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual "G" Distance "T"}
  }
  {
    description ⇐ "long identical strands"
    args ⇐ {strand1 ⇐ "GGACTGAAATCTG", strand2 ⇐ "GGACTGAAATCTG"}
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual args.strand1 Distance args.strand2}
  }
  {
    description ⇐ "long different strands"
    args ⇐ {strand1 ⇐ "GGACGGATTCTG", strand2 ⇐ "AGGACGGATTCT"}
    Test ⇐ {𝕊 ·: 9 assert.ShouldEqual args.strand1 Distance args.strand2}
  }
⟩
