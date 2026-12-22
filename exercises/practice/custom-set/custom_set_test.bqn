⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Empty, Contains, Subset, Disjoint, Equal, Add, Intersection, Difference, Union⟩ ← •Import "custom_set.bqn"

suite ⇐ ⟨
  {
    description ⇐ "empty: sets with no elements are empty"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Empty ⟨⟩}
  }
  {
    description ⇐ "empty: sets with elements are not empty"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Empty ⟨1⟩}
  }
  {
    description ⇐ "contains: nothing is contained in an empty set"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual ⟨⟩ Contains 1}
  }
  {
    description ⇐ "contains: when the element is in the set"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1‿2‿3 Contains 1}
  }
  {
    description ⇐ "contains: when the element is not in the set"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿2‿3 Contains 4}
  }
  {
    description ⇐ "subset: empty set is a subset of another empty set"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ⟨⟩ Subset ⟨⟩}
  }
  {
    description ⇐ "subset: empty set is a subset of non-empty set"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ⟨⟩ Subset ⟨1⟩}
  }
  {
    description ⇐ "subset: non-empty set is not a subset of empty set"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual ⟨1⟩ Subset ⟨⟩}
  }
  {
    description ⇐ "subset: set is a subset of set with exact same elements"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1‿2‿3 Subset 1‿2‿3}
  }
  {
    description ⇐ "subset: set is a subset of larger set with same elements"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1‿2‿3 Subset 4‿1‿2‿3}
  }
  {
    description ⇐ "subset: set is not a subset of set that does not contain its elements"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿2‿3 Subset 4‿1‿3}
  }
  {
    description ⇐ "disjoint: the empty set is disjoint with itself"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ⟨⟩ Disjoint ⟨⟩}
  }
  {
    description ⇐ "disjoint: empty set is disjoint with non-empty set"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ⟨⟩ Disjoint ⟨1⟩}
  }
  {
    description ⇐ "disjoint: non-empty set is disjoint with empty set"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ⟨1⟩ Disjoint ⟨⟩}
  }
  {
    description ⇐ "disjoint: sets are not disjoint if they share an element"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿2 Disjoint 2‿3}
  }
  {
    description ⇐ "disjoint: sets are disjoint if they share no elements"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1‿2 Disjoint 3‿4}
  }
  {
    description ⇐ "equal: empty sets are equal"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ⟨⟩ Equal ⟨⟩}
  }
  {
    description ⇐ "equal: empty set is not equal to non-empty set"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual ⟨⟩ Equal 1‿2‿3}
  }
  {
    description ⇐ "equal: non-empty set is not equal to empty set"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿2‿3 Equal ⟨⟩}
  }
  {
    description ⇐ "equal: sets with the same elements are equal"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1‿2 Equal 2‿1}
  }
  {
    description ⇐ "equal: sets with different elements are not equal"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿2‿3 Equal 1‿2‿4}
  }
  {
    description ⇐ "equal: set is not equal to larger set with same elements"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿2‿3 Equal 1‿2‿3‿4}
  }
  {
    description ⇐ "equal: set is equal to a set constructed from an array with duplicates"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ⟨1⟩ Equal 1‿1}
  }
  {
    description ⇐ "add: add to empty set"
    Test ⇐ {𝕊 ·: ⟨3⟩ assert.ShouldEqual ∧ ⟨⟩ Add 3}
  }
  {
    description ⇐ "add: add to non-empty set"
    Test ⇐ {𝕊 ·: 1‿2‿3‿4 assert.ShouldEqual ∧ 1‿2‿4 Add 3}
  }
  {
    description ⇐ "add: adding an existing element does not change the set"
    Test ⇐ {𝕊 ·: 1‿2‿3 assert.ShouldEqual ∧ 1‿2‿3 Add 3}
  }
  {
    description ⇐ "intersection: intersection of two empty sets is an empty set"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual ∧ ⟨⟩ Intersection ⟨⟩}
  }
  {
    description ⇐ "intersection: intersection of an empty set and non-empty set is an empty set"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual ∧ ⟨⟩ Intersection 3‿2‿5}
  }
  {
    description ⇐ "intersection: intersection of a non-empty set and an empty set is an empty set"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual ∧ 1‿2‿3‿4 Intersection ⟨⟩}
  }
  {
    description ⇐ "intersection: intersection of two sets with no shared elements is an empty set"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual ∧ 1‿2‿3 Intersection 4‿5‿6}
  }
  {
    description ⇐ "intersection: intersection of two sets with shared elements is a set of the shared elements"
    Test ⇐ {𝕊 ·: 2‿3 assert.ShouldEqual ∧ 1‿2‿3‿4 Intersection 3‿2‿5}
  }
  {
    description ⇐ "difference: difference of two empty sets is an empty set"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual ∧ ⟨⟩ Difference ⟨⟩}
  }
  {
    description ⇐ "difference: difference of empty set and non-empty set is an empty set"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual ∧ ⟨⟩ Difference 3‿2‿5}
  }
  {
    description ⇐ "difference: difference of a non-empty set and an empty set is the non-empty set"
    Test ⇐ {𝕊 ·: 1‿2‿3‿4 assert.ShouldEqual ∧ 1‿2‿3‿4 Difference ⟨⟩}
  }
  {
    description ⇐ "difference: difference of two non-empty sets is a set of elements that are only in the first set"
    Test ⇐ {𝕊 ·: 1‿3 assert.ShouldEqual ∧ 3‿2‿1 Difference 2‿4}
  }
  {
    description ⇐ "difference: difference removes all duplicates in the first set"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual ∧ 1‿1 Difference ⟨1⟩}
  }
  {
    description ⇐ "union: union of empty sets is an empty set"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual ∧ ⟨⟩ Union ⟨⟩}
  }
  {
    description ⇐ "union: union of an empty set and non-empty set is the non-empty set"
    Test ⇐ {𝕊 ·: ⟨2⟩ assert.ShouldEqual ∧ ⟨⟩ Union ⟨2⟩}
  }
  {
    description ⇐ "union: union of a non-empty set and empty set is the non-empty set"
    Test ⇐ {𝕊 ·: 1‿3 assert.ShouldEqual ∧ 1‿3 Union ⟨⟩}
  }
  {
    description ⇐ "union: union of non-empty sets contains all unique elements"
    Test ⇐ {𝕊 ·: 1‿2‿3 assert.ShouldEqual ∧ 1‿3 Union 2‿3}
  }
⟩
