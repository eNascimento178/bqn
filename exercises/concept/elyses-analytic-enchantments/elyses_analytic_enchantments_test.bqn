⟨assert⟩ ← •Import "unittest.bqn"
⟨Card_at, Cards_at, Cards_above, Positions_of⟩ ← •Import "elyses_analytic_enchantments.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Show one card: the second card"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual 1 Card_at 7‿3‿9}
  }
  {
    description ⇐ "Show one card: the top card"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 7 assert.ShouldEqual 0 Card_at 7‿3‿9}
  }
  {
    description ⇐ "Show several cards: two cards"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 9‿7 assert.ShouldEqual 2‿0 Cards_at 7‿3‿9}
  }
  {
    description ⇐ "Show several cards: the same card twice"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 3‿3 assert.ShouldEqual 1‿1 Cards_at 7‿3‿9}
  }
  {
    description ⇐ "Choose the high cards: two cards"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 7‿9 assert.ShouldEqual 5 Cards_above 7‿3‿9‿5}
  }
  {
    description ⇐ "Choose the high cards: no card"
    task ⇐ 3
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual 10 Cards_above 7‿3}
  }
  {
    description ⇐ "Find where a card is: two copies"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 0‿2 assert.ShouldEqual 3 Positions_of 3‿1‿3‿2}
  }
  {
    description ⇐ "Find where a card is: one copy"
    task ⇐ 4
    Test ⇐ {𝕊 ·: ⟨1⟩ assert.ShouldEqual 5 Positions_of 4‿5}
  }
  {
    description ⇐ "Find where a card is: no copy"
    task ⇐ 4
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual 8 Positions_of 4‿5}
  }
⟩
