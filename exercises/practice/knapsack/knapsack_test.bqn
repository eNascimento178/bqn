⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Maximum_value⟩ ← •Import "knapsack.bqn"

suite ⇐ ⟨
  {
    description ⇐ "no items"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 100 Maximum_value ⟨⟩}
  }
  {
    description ⇐ "one item, too heavy"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 10 Maximum_value ⟨100‿1⟩}
  }
  {
    description ⇐ "five items (cannot be greedy by weight)"
    Test ⇐ {𝕊 ·: 21 assert.ShouldEqual 10 Maximum_value ⟨2‿5, 2‿5, 2‿5, 2‿5, 10‿21⟩}
  }
  {
    description ⇐ "five items (cannot be greedy by value)"
    Test ⇐ {𝕊 ·: 80 assert.ShouldEqual 10 Maximum_value ⟨2‿20, 2‿20, 2‿20, 2‿20, 10‿50⟩}
  }
  {
    description ⇐ "example knapsack"
    Test ⇐ {𝕊 ·: 90 assert.ShouldEqual 10 Maximum_value ⟨5‿10, 4‿40, 6‿30, 4‿50⟩}
  }
  {
    description ⇐ "8 items"
    Test ⇐ {𝕊 ·: 900 assert.ShouldEqual 104 Maximum_value ⟨25‿350, 35‿400, 45‿450, 5‿20, 25‿70, 3‿8, 2‿5, 2‿5⟩}
  }
  {
    description ⇐ "15 items"
    Test ⇐ {𝕊 ·: 1458 assert.ShouldEqual 750 Maximum_value ⟨70‿135, 73‿139, 77‿149, 80‿150, 82‿156, 87‿163, 90‿173, 94‿184, 98‿192, 106‿201, 110‿210, 113‿214, 115‿221, 118‿229, 120‿240⟩}
  }
⟩
