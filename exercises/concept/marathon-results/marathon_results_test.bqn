⟨assert⟩ ← •Import "unittest.bqn"
⟨Fastest_first, Slowest_first, Finishing_order, Names_in_order⟩ ← •Import "marathon_results.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Order the times: four runners"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 155‿163‿180‿201 assert.ShouldEqual Fastest_first 180‿155‿201‿163}
  }
  {
    description ⇐ "Order the times: already in order"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 1‿2‿3 assert.ShouldEqual Fastest_first 1‿2‿3}
  }
  {
    description ⇐ "Order the times from the end: four runners"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 201‿180‿163‿155 assert.ShouldEqual Slowest_first 180‿155‿201‿163}
  }
  {
    description ⇐ "Order the times from the end: two runners"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 2‿1 assert.ShouldEqual Slowest_first 1‿2}
  }
  {
    description ⇐ "Find the finishing order: four runners"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 1‿3‿0‿2 assert.ShouldEqual Finishing_order 180‿155‿201‿163}
  }
  {
    description ⇐ "Find the finishing order: two runners"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 1‿0 assert.ShouldEqual Finishing_order 9‿8}
  }
  {
    description ⇐ "Order the names: three runners"
    task ⇐ 4
    Test ⇐ {𝕊 ·: "Ben"‿"Eva"‿"Ana" assert.ShouldEqual 180‿155‿163 Names_in_order "Ana"‿"Ben"‿"Eva"}
  }
  {
    description ⇐ "Order the names: two runners"
    task ⇐ 4
    Test ⇐ {𝕊 ·: "Eva"‿"Ana" assert.ShouldEqual 2‿1 Names_in_order "Ana"‿"Eva"}
  }
⟩
