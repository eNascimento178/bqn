⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Smallest, Largest⟩ ← •Import "palindrome_products.bqn"

suite ⇐ ⟨
  {
    description ⇐ "smallest: find the smallest palindrome from single digit factors"
    Test ⇐ {𝕊 ·: ⟨1, ⟨1‿1⟩⟩ assert.ShouldEqual 1 Smallest 9}
  }
  {
    description ⇐ "largest: find the largest palindrome from single digit factors"
    Test ⇐ {𝕊 ·: ⟨9, ⟨1‿9, 3‿3⟩⟩ assert.ShouldEqual 1 Largest 9}
  }
  {
    description ⇐ "smallest: find the smallest palindrome from double digit factors"
    Test ⇐ {𝕊 ·: ⟨121, ⟨11‿11⟩⟩ assert.ShouldEqual 10 Smallest 99}
  }
  {
    description ⇐ "largest: find the largest palindrome from double digit factors"
    Test ⇐ {𝕊 ·: ⟨9009, ⟨91‿99⟩⟩ assert.ShouldEqual 10 Largest 99}
  }
  {
    description ⇐ "smallest: find the smallest palindrome from triple digit factors"
    Test ⇐ {𝕊 ·: ⟨10201, ⟨101‿101⟩⟩ assert.ShouldEqual 100 Smallest 999}
  }
  {
    description ⇐ "largest: find the largest palindrome from triple digit factors"
    Test ⇐ {𝕊 ·: ⟨906609, ⟨913‿993⟩⟩ assert.ShouldEqual 100 Largest 999}
  }
  {
    description ⇐ "smallest: find the smallest palindrome from four digit factors"
    Test ⇐ {𝕊 ·: ⟨1002001, ⟨1001‿1001⟩⟩ assert.ShouldEqual 1000 Smallest 9999}
  }
  {
    description ⇐ "largest: find the largest palindrome from four digit factors"
    Test ⇐ {𝕊 ·: ⟨99000099, ⟨9901‿9999⟩⟩ assert.ShouldEqual 1000 Largest 9999}
  }
  {
    description ⇐ "smallest: empty result for smallest if no palindrome in the range"
    Test ⇐ {𝕊 ·: ⟨@, ⟨⟩⟩ assert.ShouldEqual 1002 Smallest 1003}
  }
  {
    description ⇐ "largest: empty result for largest if no palindrome in the range"
    Test ⇐ {𝕊 ·: ⟨@, ⟨⟩⟩ assert.ShouldEqual 15 Largest 15}
  }
  {
    description ⇐ "smallest: error result for smallest if min is more than max"
    Test ⇐ {𝕊 ·: 10000 Smallest assert._shouldFailWith_ "min must be <= max" 1}
  }
  {
    description ⇐ "largest: error result for largest if min is more than max"
    Test ⇐ {𝕊 ·: 2 Largest assert._shouldFailWith_ "min must be <= max" 1}
  }
  {
    description ⇐ "smallest: smallest product does not use the smallest factor"
    Test ⇐ {𝕊 ·: ⟨10988901, ⟨3297‿3333⟩⟩ assert.ShouldEqual 3215 Smallest 4000}
  }
⟩
