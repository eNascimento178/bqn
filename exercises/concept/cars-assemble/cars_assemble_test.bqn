⟨assert⟩ ← •Import "unittest.bqn"
⟨Success_rate, Line_status, Cars_needed⟩ ← •Import "cars_assemble.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Find the success rate: off"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Success_rate 0}
  }
  {
    description ⇐ "Find the success rate: speed 1"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 100 assert.ShouldEqual Success_rate 1}
  }
  {
    description ⇐ "Find the success rate: speed 4"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 100 assert.ShouldEqual Success_rate 4}
  }
  {
    description ⇐ "Find the success rate: speed 5"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 90 assert.ShouldEqual Success_rate 5}
  }
  {
    description ⇐ "Find the success rate: speed 8"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 90 assert.ShouldEqual Success_rate 8}
  }
  {
    description ⇐ "Find the success rate: speed 9"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 80 assert.ShouldEqual Success_rate 9}
  }
  {
    description ⇐ "Find the success rate: speed 10"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 77 assert.ShouldEqual Success_rate 10}
  }
  {
    description ⇐ "Describe the line: off"
    task ⇐ 2
    Test ⇐ {𝕊 ·: "off" assert.ShouldEqual Line_status 0}
  }
  {
    description ⇐ "Describe the line: speed 6"
    task ⇐ 2
    Test ⇐ {𝕊 ·: "running" assert.ShouldEqual Line_status 6}
  }
  {
    description ⇐ "Describe the line: speed 10"
    task ⇐ 2
    Test ⇐ {𝕊 ·: "full speed" assert.ShouldEqual Line_status 10}
  }
  {
    description ⇐ "Limit an order: a normal order"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 120 assert.ShouldEqual Cars_needed 120}
  }
  {
    description ⇐ "Limit an order: too many cars"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 500 assert.ShouldEqual Cars_needed 800}
  }
  {
    description ⇐ "Limit an order: a negative order"
    task ⇐ 3
    Test ⇐ {𝕊 ·: ¯1 assert.ShouldEqual Cars_needed ¯3}
  }
⟩
