⟨assert⟩ ← •Import "unittest.bqn"
⟨Append, Concat, _filter, Length, _map, _foldl, _foldr, Reverse⟩ ← •Import "list_ops.bqn"

suite ⇐ ⟨
  {
    description ⇐ "append: empty lists"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual ⟨⟩ Append ⟨⟩}
  }
  {
    description ⇐ "append: list to empty list"
    Test ⇐ {𝕊 ·: 1‿2‿3‿4 assert.ShouldEqual ⟨⟩ Append 1‿2‿3‿4}
  }
  {
    description ⇐ "append: empty list to list"
    Test ⇐ {𝕊 ·: 1‿2‿3‿4 assert.ShouldEqual 1‿2‿3‿4 Append ⟨⟩}
  }
  {
    description ⇐ "append: non-empty lists"
    Test ⇐ {𝕊 ·: 1‿2‿2‿3‿4‿5 assert.ShouldEqual 1‿2 Append 2‿3‿4‿5}
  }
  {
    description ⇐ "concat: empty list"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Concat ⟨⟩}
  }
  {
    description ⇐ "concat: list of lists"
    Test ⇐ {𝕊 ·: 1‿2‿3‿4‿5‿6 assert.ShouldEqual Concat ⟨1‿2, ⟨3⟩, ⟨⟩, 4‿5‿6⟩}
  }
  {
    description ⇐ "concat: list of nested lists"
    Test ⇐ {𝕊 ·: ⟨⟨1⟩, ⟨2⟩, ⟨3⟩, ⟨⟩, 4‿5‿6⟩ assert.ShouldEqual Concat ⟨⟨⟨1⟩, ⟨2⟩⟩, ⟨⟨3⟩⟩, ⟨⟨⟩⟩, ⟨4‿5‿6⟩⟩}
  }
  {
    description ⇐ "filter: empty list"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual {1=2|𝕩} _filter ⟨⟩}
  }
  {
    description ⇐ "filter: non-empty list"
    Test ⇐ {𝕊 ·: 1‿3‿5 assert.ShouldEqual {1=2|𝕩} _filter 1‿2‿3‿5}
  }
  {
    description ⇐ "length: empty list"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Length ⟨⟩}
  }
  {
    description ⇐ "length: non-empty list"
    Test ⇐ {𝕊 ·: 4 assert.ShouldEqual Length 1‿2‿3‿4}
  }
  {
    description ⇐ "map: empty list"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual {𝕩+1} _map ⟨⟩}
  }
  {
    description ⇐ "map: non-empty list"
    Test ⇐ {𝕊 ·: 2‿4‿6‿8 assert.ShouldEqual {𝕩+1} _map 1‿3‿5‿7}
  }
  {
    description ⇐ "foldl: empty list"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual 2 {𝕩×𝕨} _foldl ⟨⟩}
  }
  {
    description ⇐ "foldl: direction independent function applied to non-empty list"
    Test ⇐ {𝕊 ·: 15 assert.ShouldEqual 5 {𝕩+𝕨} _foldl 1‿2‿3‿4}
  }
  {
    description ⇐ "foldl: direction dependent function applied to non-empty list"
    Test ⇐ {𝕊 ·: 64 assert.ShouldEqual 24 {𝕩÷𝕨} _foldl 1‿2‿3‿4}
  }
  {
    description ⇐ "foldr: empty list"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual 2 {𝕩×𝕨} _foldr ⟨⟩}
  }
  {
    description ⇐ "foldr: direction independent function applied to non-empty list"
    Test ⇐ {𝕊 ·: 15 assert.ShouldEqual 5 {𝕩+𝕨} _foldr 1‿2‿3‿4}
  }
  {
    description ⇐ "foldr: direction dependent function applied to non-empty list"
    Test ⇐ {𝕊 ·: 9 assert.ShouldEqual 24 {𝕩÷𝕨} _foldr 1‿2‿3‿4}
  }
  {
    description ⇐ "reverse: empty list"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Reverse ⟨⟩}
  }
  {
    description ⇐ "reverse: non-empty even-length list"
    Test ⇐ {𝕊 ·: 7‿5‿3‿1 assert.ShouldEqual Reverse 1‿3‿5‿7}
  }
  {
    description ⇐ "reverse: non-empty odd-length list"
    Test ⇐ {𝕊 ·: 13‿11‿9‿7‿5‿3‿1 assert.ShouldEqual Reverse 1‿3‿5‿7‿9‿11‿13}
  }
  {
    description ⇐ "reverse: list of lists is not flattened"
    Test ⇐ {𝕊 ·: ⟨4‿5‿6, ⟨⟩, ⟨3⟩, 1‿2⟩ assert.ShouldEqual Reverse ⟨1‿2, ⟨3⟩, ⟨⟩, 4‿5‿6⟩}
  }
⟩
