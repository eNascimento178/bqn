⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Total⟩ ← •Import "book_store.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Only a single book"
    Test ⇐ {𝕊 ·: 800 assert.ShouldEqual Total ⟨1⟩}
  }
  {
    description ⇐ "Two of the same book"
    Test ⇐ {𝕊 ·: 1600 assert.ShouldEqual Total 2‿2}
  }
  {
    description ⇐ "Empty basket"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Total ⟨⟩}
  }
  {
    description ⇐ "Two different books"
    Test ⇐ {𝕊 ·: 1520 assert.ShouldEqual Total 1‿2}
  }
  {
    description ⇐ "Three different books"
    Test ⇐ {𝕊 ·: 2160 assert.ShouldEqual Total 1‿2‿3}
  }
  {
    description ⇐ "Four different books"
    Test ⇐ {𝕊 ·: 2560 assert.ShouldEqual Total 1‿2‿3‿4}
  }
  {
    description ⇐ "Five different books"
    Test ⇐ {𝕊 ·: 3000 assert.ShouldEqual Total 1‿2‿3‿4‿5}
  }
  {
    description ⇐ "Two groups of four is cheaper than group of five plus group of three"
    Test ⇐ {𝕊 ·: 5120 assert.ShouldEqual Total 1‿1‿2‿2‿3‿3‿4‿5}
  }
  {
    description ⇐ "Two groups of four is cheaper than groups of five and three"
    Test ⇐ {𝕊 ·: 5120 assert.ShouldEqual Total 1‿1‿2‿3‿4‿4‿5‿5}
  }
  {
    description ⇐ "Group of four plus group of two is cheaper than two groups of three"
    Test ⇐ {𝕊 ·: 4080 assert.ShouldEqual Total 1‿1‿2‿2‿3‿4}
  }
  {
    description ⇐ "Two each of first four books and one copy each of rest"
    Test ⇐ {𝕊 ·: 5560 assert.ShouldEqual Total 1‿1‿2‿2‿3‿3‿4‿4‿5}
  }
  {
    description ⇐ "Two copies of each book"
    Test ⇐ {𝕊 ·: 6000 assert.ShouldEqual Total 1‿1‿2‿2‿3‿3‿4‿4‿5‿5}
  }
  {
    description ⇐ "Three copies of first book and two each of remaining"
    Test ⇐ {𝕊 ·: 6800 assert.ShouldEqual Total 1‿1‿2‿2‿3‿3‿4‿4‿5‿5‿1}
  }
  {
    description ⇐ "Three each of first two books and two each of remaining books"
    Test ⇐ {𝕊 ·: 7520 assert.ShouldEqual Total 1‿1‿2‿2‿3‿3‿4‿4‿5‿5‿1‿2}
  }
  {
    description ⇐ "Four groups of four are cheaper than two groups each of five and three"
    Test ⇐ {𝕊 ·: 10240 assert.ShouldEqual Total 1‿1‿2‿2‿3‿3‿4‿5‿1‿1‿2‿2‿3‿3‿4‿5}
  }
  {
    description ⇐ "Check that groups of four are created properly even when there are more groups of three than groups of five"
    Test ⇐ {𝕊 ·: 14560 assert.ShouldEqual Total 1‿1‿1‿1‿1‿1‿2‿2‿2‿2‿2‿2‿3‿3‿3‿3‿3‿3‿4‿4‿5‿5}
  }
  {
    description ⇐ "One group of one and four is cheaper than one group of two and three"
    Test ⇐ {𝕊 ·: 3360 assert.ShouldEqual Total 1‿1‿2‿3‿4}
  }
  {
    description ⇐ "One group of one and two plus three groups of four is cheaper than one group of each size"
    Test ⇐ {𝕊 ·: 10000 assert.ShouldEqual Total 1‿2‿2‿3‿3‿3‿4‿4‿4‿4‿5‿5‿5‿5‿5}
  }
⟩
