⟨assert⟩ ← •Import "unittest.bqn"
⟨Pack, Bag_weights, Count_items, Item_positions⟩ ← •Import "inventory_management.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Pack the bags: two bags"
    task ⇐ 1
    Test ⇐ {𝕊 ·: ⟨"wood"‿"coal", ⟨"rope"⟩⟩ assert.ShouldEqual 0‿1‿0 Pack "wood"‿"rope"‿"coal"}
  }
  {
    description ⇐ "Pack the bags: something stays on the ground"
    task ⇐ 1
    Test ⇐ {𝕊 ·: ⟨⟨"rope"⟩, ⟨"coal"⟩⟩ assert.ShouldEqual ¯1‿0‿1 Pack "wood"‿"rope"‿"coal"}
  }
  {
    description ⇐ "Weigh the bags: two bags"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 7‿4 assert.ShouldEqual 0‿1‿0 Bag_weights 5‿4‿2}
  }
  {
    description ⇐ "Weigh the bags: one bag"
    task ⇐ 2
    Test ⇐ {𝕊 ·: ⟨6⟩ assert.ShouldEqual 0‿0‿0 Bag_weights 1‿2‿3}
  }
  {
    description ⇐ "Count the things: two kinds"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 2‿1 assert.ShouldEqual Count_items "wood"‿"coal"‿"wood"}
  }
  {
    description ⇐ "Count the things: one kind"
    task ⇐ 3
    Test ⇐ {𝕊 ·: ⟨3⟩ assert.ShouldEqual Count_items "gold"‿"gold"‿"gold"}
  }
  {
    description ⇐ "Find the things: two kinds"
    task ⇐ 4
    Test ⇐ {𝕊 ·: ⟨0‿2, ⟨1⟩⟩ assert.ShouldEqual Item_positions "wood"‿"coal"‿"wood"}
  }
  {
    description ⇐ "Find the things: all different"
    task ⇐ 4
    Test ⇐ {𝕊 ·: ⟨⟨0⟩, ⟨1⟩⟩ assert.ShouldEqual Item_positions "wood"‿"coal"}
  }
⟩
