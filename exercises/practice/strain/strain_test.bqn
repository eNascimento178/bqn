⟨assert⟩ ← •Import "../../unittest.bqn"
⟨_keep, _discard⟩ ← •Import "strain.bqn"

suite ⇐ ⟨
  {
    description ⇐ "keep: keep on empty list returns empty list"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual {1⊣𝕩} _keep ⟨⟩}
  }
  {
    description ⇐ "keep: keeps everything"
    Test ⇐ {𝕊 ·: 1‿3‿5 assert.ShouldEqual {1⊣𝕩} _keep 1‿3‿5}
  }
  {
    description ⇐ "keep: keeps nothing"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual {0⊣𝕩} _keep 1‿3‿5}
  }
  {
    description ⇐ "keep: keeps first and last"
    Test ⇐ {𝕊 ·: 1‿3 assert.ShouldEqual {1=2|𝕩} _keep 1‿2‿3}
  }
  {
    description ⇐ "keep: keeps neither first nor last"
    Test ⇐ {𝕊 ·: ⟨2⟩ assert.ShouldEqual {0=2|𝕩} _keep 1‿2‿3}
  }
  {
    description ⇐ "keep: keeps strings"
    Test ⇐ {𝕊 ·: ⟨"zebra", "zombies", "zealot"⟩ assert.ShouldEqual {'z'=⊑𝕩} _keep ⟨"apple", "zebra", "banana", "zombies", "cherimoya", "zealot"⟩}
  }
  {
    description ⇐ "keep: keeps lists"
    Test ⇐ {𝕊 ·: ⟨5‿5‿5, 5‿1‿2, 1‿5‿2, 1‿2‿5⟩ assert.ShouldEqual {∨´5=𝕩} _keep ⟨1‿2‿3, 5‿5‿5, 5‿1‿2, 2‿1‿2, 1‿5‿2, 2‿2‿1, 1‿2‿5⟩}
  }
  {
    description ⇐ "discard: discard on empty list returns empty list"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual {1⊣𝕩} _discard ⟨⟩}
  }
  {
    description ⇐ "discard: discards everything"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual {1⊣𝕩} _discard 1‿3‿5}
  }
  {
    description ⇐ "discard: discards nothing"
    Test ⇐ {𝕊 ·: 1‿3‿5 assert.ShouldEqual {0⊣𝕩} _discard 1‿3‿5}
  }
  {
    description ⇐ "discard: discards first and last"
    Test ⇐ {𝕊 ·: ⟨2⟩ assert.ShouldEqual {1=2|𝕩} _discard 1‿2‿3}
  }
  {
    description ⇐ "discard: discards neither first nor last"
    Test ⇐ {𝕊 ·: 1‿3 assert.ShouldEqual {0=2|𝕩} _discard 1‿2‿3}
  }
  {
    description ⇐ "discard: discards strings"
    Test ⇐ {𝕊 ·: ⟨"apple", "banana", "cherimoya"⟩ assert.ShouldEqual {'z'=⊑𝕩} _discard ⟨"apple", "zebra", "banana", "zombies", "cherimoya", "zealot"⟩}
  }
  {
    description ⇐ "discard: discards lists"
    Test ⇐ {𝕊 ·: ⟨1‿2‿3, 2‿1‿2, 2‿2‿1⟩ assert.ShouldEqual {∨´5=𝕩} _discard ⟨1‿2‿3, 5‿5‿5, 5‿1‿2, 2‿1‿2, 1‿5‿2, 2‿2‿1, 1‿2‿5⟩}
  }
⟩
