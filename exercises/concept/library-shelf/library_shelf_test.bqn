⟨assert⟩ ← •Import "unittest.bqn"
⟨Has_books, Positions, Missing_books, Find_rooms⟩ ← •Import "library_shelf.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Check which books are there: one is missing"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 1‿0 assert.ShouldEqual "Emma"‿"Dracula"‿"Ulysses" Has_books "Dracula"‿"Walden"}
  }
  {
    description ⇐ "Check which books are there: one title"
    task ⇐ 1
    Test ⇐ {𝕊 ·: ⟨1⟩ assert.ShouldEqual "Emma"‿"Dracula" Has_books ⟨"Emma"⟩}
  }
  {
    description ⇐ "Find the positions: two books"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 2‿0 assert.ShouldEqual "Emma"‿"Dracula"‿"Ulysses" Positions "Ulysses"‿"Emma"}
  }
  {
    description ⇐ "Find the positions: a missing book"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 1‿2 assert.ShouldEqual "Emma"‿"Dracula" Positions "Dracula"‿"Walden"}
  }
  {
    description ⇐ "Find what is missing: two are missing"
    task ⇐ 3
    Test ⇐ {𝕊 ·: "Ulysses"‿"Walden" assert.ShouldEqual "Emma"‿"Dracula" Missing_books "Ulysses"‿"Emma"‿"Walden"}
  }
  {
    description ⇐ "Find what is missing: nothing is missing"
    task ⇐ 3
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual "Emma"‿"Dracula" Missing_books ⟨"Emma"⟩}
  }
  {
    description ⇐ "Find the rooms: two books"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 4‿2 assert.ShouldEqual ⟨"Emma"‿"Dracula"‿"Ulysses", 2‿7‿4⟩ Find_rooms "Ulysses"‿"Emma"}
  }
  {
    description ⇐ "Find the rooms: the same book twice"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 7‿7 assert.ShouldEqual ⟨"Emma"‿"Dracula", 2‿7⟩ Find_rooms "Dracula"‿"Dracula"}
  }
⟩
