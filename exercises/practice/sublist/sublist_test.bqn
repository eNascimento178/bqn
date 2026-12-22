⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Sublist⟩ ← •Import "sublist.bqn"

suite ⇐ ⟨
  {
    description ⇐ "empty lists"
    Test ⇐ {𝕊 ·: "equal" assert.ShouldEqual ⟨⟩ Sublist ⟨⟩}
  }
  {
    description ⇐ "empty list within non empty list"
    Test ⇐ {𝕊 ·: "sublist" assert.ShouldEqual ⟨⟩ Sublist 1‿2‿3}
  }
  {
    description ⇐ "non empty list contains empty list"
    Test ⇐ {𝕊 ·: "superlist" assert.ShouldEqual 1‿2‿3 Sublist ⟨⟩}
  }
  {
    description ⇐ "list equals itself"
    Test ⇐ {𝕊 ·: "equal" assert.ShouldEqual 1‿2‿3 Sublist 1‿2‿3}
  }
  {
    description ⇐ "different lists"
    Test ⇐ {𝕊 ·: "unequal" assert.ShouldEqual 1‿2‿3 Sublist 2‿3‿4}
  }
  {
    description ⇐ "false start"
    Test ⇐ {𝕊 ·: "sublist" assert.ShouldEqual 1‿2‿5 Sublist 0‿1‿2‿3‿1‿2‿5‿6}
  }
  {
    description ⇐ "consecutive"
    Test ⇐ {𝕊 ·: "sublist" assert.ShouldEqual 1‿1‿2 Sublist 0‿1‿1‿1‿2‿1‿2}
  }
  {
    description ⇐ "sublist at start"
    Test ⇐ {𝕊 ·: "sublist" assert.ShouldEqual 0‿1‿2 Sublist 0‿1‿2‿3‿4‿5}
  }
  {
    description ⇐ "sublist in middle"
    Test ⇐ {𝕊 ·: "sublist" assert.ShouldEqual 2‿3‿4 Sublist 0‿1‿2‿3‿4‿5}
  }
  {
    description ⇐ "sublist at end"
    Test ⇐ {𝕊 ·: "sublist" assert.ShouldEqual 3‿4‿5 Sublist 0‿1‿2‿3‿4‿5}
  }
  {
    description ⇐ "at start of superlist"
    Test ⇐ {𝕊 ·: "superlist" assert.ShouldEqual 0‿1‿2‿3‿4‿5 Sublist 0‿1‿2}
  }
  {
    description ⇐ "in middle of superlist"
    Test ⇐ {𝕊 ·: "superlist" assert.ShouldEqual 0‿1‿2‿3‿4‿5 Sublist 2‿3}
  }
  {
    description ⇐ "at end of superlist"
    Test ⇐ {𝕊 ·: "superlist" assert.ShouldEqual 0‿1‿2‿3‿4‿5 Sublist 3‿4‿5}
  }
  {
    description ⇐ "first list missing element from second list"
    Test ⇐ {𝕊 ·: "unequal" assert.ShouldEqual 1‿3 Sublist 1‿2‿3}
  }
  {
    description ⇐ "second list missing element from first list"
    Test ⇐ {𝕊 ·: "unequal" assert.ShouldEqual 1‿2‿3 Sublist 1‿3}
  }
  {
    description ⇐ "first list missing additional digits from second list"
    Test ⇐ {𝕊 ·: "unequal" assert.ShouldEqual 1‿2 Sublist 1‿22}
  }
  {
    description ⇐ "order matters to a list"
    Test ⇐ {𝕊 ·: "unequal" assert.ShouldEqual 1‿2‿3 Sublist 3‿2‿1}
  }
  {
    description ⇐ "same digits but different numbers"
    Test ⇐ {𝕊 ·: "unequal" assert.ShouldEqual 1‿0‿1 Sublist 10‿1}
  }
⟩
