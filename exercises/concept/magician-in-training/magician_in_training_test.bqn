⟨assert⟩ ← •Import "unittest.bqn"
⟨Raise_top, Flip_top, Double_low, Hide_cards⟩ ← •Import "magician_in_training.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Raise the top card: one more"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 8‿3‿9 assert.ShouldEqual 1 Raise_top 7‿3‿9}
  }
  {
    description ⇐ "Raise the top card: ten more"
    task ⇐ 1
    Test ⇐ {𝕊 ·: ⟨12⟩ assert.ShouldEqual 10 Raise_top ⟨2⟩}
  }
  {
    description ⇐ "Turn some cards over: two of four"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 2‿1‿3‿4 assert.ShouldEqual 2 Flip_top 1‿2‿3‿4}
  }
  {
    description ⇐ "Turn some cards over: three of four"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 3‿2‿1‿4 assert.ShouldEqual 3 Flip_top 1‿2‿3‿4}
  }
  {
    description ⇐ "Double the low cards: two low cards"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 7‿6‿9‿4 assert.ShouldEqual 5 Double_low 7‿3‿9‿2}
  }
  {
    description ⇐ "Double the low cards: no low card"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 7‿3 assert.ShouldEqual 1 Double_low 7‿3}
  }
  {
    description ⇐ "Hide some cards: two cards"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 0‿3‿0 assert.ShouldEqual 0‿2 Hide_cards 7‿3‿9}
  }
  {
    description ⇐ "Hide some cards: one card"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 5‿0 assert.ShouldEqual ⟨1⟩ Hide_cards 5‿6}
  }
⟩
