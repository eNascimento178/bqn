⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Triplets_with_sum⟩ ← •Import "pythagorean_triplet.bqn"

suite ⇐ ⟨
  {
    description ⇐ "triplets whose sum is 12"
    Test ⇐ {𝕊 ·: ⟨3‿4‿5⟩ assert.ShouldEqual Triplets_with_sum 12}
  }
  {
    description ⇐ "triplets whose sum is 108"
    Test ⇐ {𝕊 ·: ⟨27‿36‿45⟩ assert.ShouldEqual Triplets_with_sum 108}
  }
  {
    description ⇐ "triplets whose sum is 1000"
    Test ⇐ {𝕊 ·: ⟨200‿375‿425⟩ assert.ShouldEqual Triplets_with_sum 1000}
  }
  {
    description ⇐ "no matching triplets for 1001"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Triplets_with_sum 1001}
  }
  {
    description ⇐ "returns all matching triplets"
    Test ⇐ {𝕊 ·: ⟨9‿40‿41, 15‿36‿39⟩ assert.ShouldEqual Triplets_with_sum 90}
  }
  {
    description ⇐ "several matching triplets"
    Test ⇐ {𝕊 ·: ⟨40‿399‿401, 56‿390‿394, 105‿360‿375, 120‿350‿370, 140‿336‿364, 168‿315‿357, 210‿280‿350, 240‿252‿348⟩ assert.ShouldEqual Triplets_with_sum 840}
  }
  {
    description ⇐ "triplets for large number"
    Test ⇐ {𝕊 ·: ⟨1200‿14375‿14425, 1875‿14000‿14125, 5000‿12000‿13000, 6000‿11250‿12750, 7500‿10000‿12500⟩ assert.ShouldEqual Triplets_with_sum 30000}
  }
⟩
