⟨assert⟩ ← •Import "unittest.bqn"
⟨Flatten⟩ ← •Import "flatten_array.bqn"

suite ⇐ ⟨
  {
    description ⇐ "empty"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Flatten ⟨⟩}
  }
  {
    description ⇐ "no nesting"
    Test ⇐ {𝕊 ·: 0‿1‿2 assert.ShouldEqual Flatten 0‿1‿2}
  }
  {
    description ⇐ "flattens a nested array"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Flatten ⟨⟨⟨⟩⟩⟩}
  }
  {
    description ⇐ "flattens array with just integers present"
    Test ⇐ {𝕊 ·: 1‿2‿3‿4‿5‿6‿7‿8 assert.ShouldEqual Flatten ⟨1, 2‿3‿4‿5‿6‿7, 8⟩}
  }
  {
    description ⇐ "5 level nesting"
    Test ⇐ {𝕊 ·: 0‿2‿2‿3‿8‿100‿4‿50‿¯2 assert.ShouldEqual Flatten ⟨0, 2, ⟨2‿3, 8, 100, 4, ⟨⟨⟨50⟩⟩⟩⟩, ¯2⟩}
  }
  {
    description ⇐ "5 level nesting with multiple nested arrays"
    Test ⇐ {𝕊 ·: 1‿2‿3‿4‿5‿6‿7‿8 assert.ShouldEqual Flatten ⟨1, ⟨2, ⟨⟨3⟩⟩, ⟨4, ⟨⟨5⟩⟩⟩, 6, 7⟩, 8⟩}
  }
  {
    description ⇐ "null values are omitted from the final result"
    Test ⇐ {𝕊 ·: 1‿2 assert.ShouldEqual Flatten ⟨1, 2, @⟩}
  }
  {
    description ⇐ "consecutive null values at the front of the array are omitted from the final result"
    Test ⇐ {𝕊 ·: ⟨3⟩ assert.ShouldEqual Flatten ⟨@, @, 3⟩}
  }
  {
    description ⇐ "consecutive null values in the middle of the array are omitted from the final result"
    Test ⇐ {𝕊 ·: 1‿4 assert.ShouldEqual Flatten ⟨1, @, @, 4⟩}
  }
  {
    description ⇐ "4 level nested array with null values"
    Test ⇐ {𝕊 ·: 0‿2‿2‿3‿8‿100‿¯2 assert.ShouldEqual Flatten ⟨0, 2, ⟨2‿3, 8, ⟨⟨100⟩⟩, @, ⟨⟨@⟩⟩⟩, ¯2⟩}
  }
  {
    description ⇐ "all values in nested array are null"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Flatten ⟨@, ⟨⟨⟨@⟩⟩⟩, @, @, ⟨⟨@, @⟩, @⟩, @⟩}
  }
⟩
