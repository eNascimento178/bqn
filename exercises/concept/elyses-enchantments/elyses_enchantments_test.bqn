⟨assert⟩ ← •Import "unittest.bqn"
⟨New_deck, Deck_size, Top_cards, Add_cards, Turn_over⟩ ← •Import "elyses_enchantments.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Open a new deck: five cards"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 1‿2‿3‿4‿5 assert.ShouldEqual New_deck 5}
  }
  {
    description ⇐ "Open a new deck: one card"
    task ⇐ 1
    Test ⇐ {𝕊 ·: ⟨1⟩ assert.ShouldEqual New_deck 1}
  }
  {
    description ⇐ "Count the cards: three cards"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Deck_size 7‿3‿9}
  }
  {
    description ⇐ "Count the cards: five cards"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual Deck_size 2‿2‿8‿1‿5}
  }
  {
    description ⇐ "Count the cards: no cards"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Deck_size ⟨⟩}
  }
  {
    description ⇐ "Take cards from the top: two cards"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 7‿3 assert.ShouldEqual 2 Top_cards 7‿3‿9}
  }
  {
    description ⇐ "Take cards from the top: the whole deck"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 4‿5‿6 assert.ShouldEqual 3 Top_cards 4‿5‿6}
  }
  {
    description ⇐ "Add cards at the bottom: add two cards"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 7‿3‿9‿4‿4 assert.ShouldEqual 7‿3‿9 Add_cards 4‿4}
  }
  {
    description ⇐ "Add cards at the bottom: add one card"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 1‿2‿1 assert.ShouldEqual 1‿2 Add_cards ⟨1⟩}
  }
  {
    description ⇐ "Turn the deck over: three cards"
    task ⇐ 5
    Test ⇐ {𝕊 ·: 9‿3‿7 assert.ShouldEqual Turn_over 7‿3‿9}
  }
  {
    description ⇐ "Turn the deck over: four cards"
    task ⇐ 5
    Test ⇐ {𝕊 ·: 4‿3‿2‿1 assert.ShouldEqual Turn_over 1‿2‿3‿4}
  }
⟩
