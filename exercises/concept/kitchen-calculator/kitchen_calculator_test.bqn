⟨assert⟩ ← •Import "unittest.bqn"
⟨Spread, Jug_size, Not_whole, Shares⟩ ← •Import "kitchen_calculator.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Compare the ingredients: three ingredients"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Spread 5‿4‿7}
  }
  {
    description ⇐ "Compare the ingredients: all the same"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Spread 9‿9}
  }
  {
    description ⇐ "Choose a jug: with decimals"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 13 assert.ShouldEqual Jug_size 5‿7.5}
  }
  {
    description ⇐ "Choose a jug: whole numbers"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 11 assert.ShouldEqual Jug_size 5‿6}
  }
  {
    description ⇐ "Find the inexact amounts: one of three"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 0‿1‿0 assert.ShouldEqual Not_whole 5‿7.5‿10}
  }
  {
    description ⇐ "Find the inexact amounts: none"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 0‿0 assert.ShouldEqual Not_whole 1‿2}
  }
  {
    description ⇐ "Find the share of each ingredient: two ingredients"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 0.25‿0.75 assert.ShouldEqual Shares 50‿150}
  }
  {
    description ⇐ "Find the share of each ingredient: one ingredient"
    task ⇐ 4
    Test ⇐ {𝕊 ·: ⟨1⟩ assert.ShouldEqual Shares ⟨8⟩}
  }
⟩
