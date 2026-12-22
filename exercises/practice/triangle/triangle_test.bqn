⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Equilateral, Isosceles, Scalene⟩ ← •Import "triangle.bqn"

suite ⇐ ⟨
  {
    description ⇐ "equilateral: all sides are equal"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Equilateral 2‿2‿2}
  }
  {
    description ⇐ "equilateral: any side is unequal"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Equilateral 2‿3‿2}
  }
  {
    description ⇐ "equilateral: no sides are equal"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Equilateral 5‿4‿6}
  }
  {
    description ⇐ "equilateral: all zero sides is not a triangle"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Equilateral 0‿0‿0}
  }
  {
    description ⇐ "equilateral: sides may be floats"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Equilateral 0.5‿0.5‿0.5}
  }
  {
    description ⇐ "isosceles: last two sides are equal"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Isosceles 3‿4‿4}
  }
  {
    description ⇐ "isosceles: first two sides are equal"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Isosceles 4‿4‿3}
  }
  {
    description ⇐ "isosceles: first and last sides are equal"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Isosceles 4‿3‿4}
  }
  {
    description ⇐ "isosceles: equilateral triangles are also isosceles"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Isosceles 4‿4‿4}
  }
  {
    description ⇐ "isosceles: no sides are equal"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Isosceles 2‿3‿4}
  }
  {
    description ⇐ "isosceles: first triangle inequality violation"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Isosceles 1‿1‿3}
  }
  {
    description ⇐ "isosceles: second triangle inequality violation"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Isosceles 1‿3‿1}
  }
  {
    description ⇐ "isosceles: third triangle inequality violation"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Isosceles 3‿1‿1}
  }
  {
    description ⇐ "isosceles: sides may be floats"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Isosceles 0.5‿0.4‿0.5}
  }
  {
    description ⇐ "scalene: no sides are equal"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Scalene 5‿4‿6}
  }
  {
    description ⇐ "scalene: all sides are equal"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Scalene 4‿4‿4}
  }
  {
    description ⇐ "scalene: first and second sides are equal"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Scalene 4‿4‿3}
  }
  {
    description ⇐ "scalene: first and third sides are equal"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Scalene 3‿4‿3}
  }
  {
    description ⇐ "scalene: second and third sides are equal"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Scalene 4‿3‿3}
  }
  {
    description ⇐ "scalene: may not violate triangle inequality"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Scalene 7‿3‿2}
  }
  {
    description ⇐ "scalene: sides may be floats"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Scalene 0.5‿0.4‿0.6}
  }
⟩
