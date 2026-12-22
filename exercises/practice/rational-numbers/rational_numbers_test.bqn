⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Add, Sub, Mul, Div, Abs, Exprational, Expreal, Reduce⟩ ← •Import "rational_numbers.bqn"

suite ⇐ ⟨
  {
    description ⇐ "add: Add two positive rational numbers"
    Test ⇐ {𝕊 ·: 7‿6 assert.ShouldEqual 1‿2 Add 2‿3}
  }
  {
    description ⇐ "add: Add a positive rational number and a negative rational number"
    Test ⇐ {𝕊 ·: ¯1‿6 assert.ShouldEqual 1‿2 Add ¯2‿3}
  }
  {
    description ⇐ "add: Add two negative rational numbers"
    Test ⇐ {𝕊 ·: ¯7‿6 assert.ShouldEqual ¯1‿2 Add ¯2‿3}
  }
  {
    description ⇐ "add: Add a rational number to its additive inverse"
    Test ⇐ {𝕊 ·: 0‿1 assert.ShouldEqual 1‿2 Add ¯1‿2}
  }
  {
    description ⇐ "sub: Subtract two positive rational numbers"
    Test ⇐ {𝕊 ·: ¯1‿6 assert.ShouldEqual 1‿2 Sub 2‿3}
  }
  {
    description ⇐ "sub: Subtract a positive rational number and a negative rational number"
    Test ⇐ {𝕊 ·: 7‿6 assert.ShouldEqual 1‿2 Sub ¯2‿3}
  }
  {
    description ⇐ "sub: Subtract two negative rational numbers"
    Test ⇐ {𝕊 ·: 1‿6 assert.ShouldEqual ¯1‿2 Sub ¯2‿3}
  }
  {
    description ⇐ "sub: Subtract a rational number from itself"
    Test ⇐ {𝕊 ·: 0‿1 assert.ShouldEqual 1‿2 Sub 1‿2}
  }
  {
    description ⇐ "mul: Multiply two positive rational numbers"
    Test ⇐ {𝕊 ·: 1‿3 assert.ShouldEqual 1‿2 Mul 2‿3}
  }
  {
    description ⇐ "mul: Multiply a negative rational number by a positive rational number"
    Test ⇐ {𝕊 ·: ¯1‿3 assert.ShouldEqual ¯1‿2 Mul 2‿3}
  }
  {
    description ⇐ "mul: Multiply two negative rational numbers"
    Test ⇐ {𝕊 ·: 1‿3 assert.ShouldEqual ¯1‿2 Mul ¯2‿3}
  }
  {
    description ⇐ "mul: Multiply a rational number by its reciprocal"
    Test ⇐ {𝕊 ·: 1‿1 assert.ShouldEqual 1‿2 Mul 2‿1}
  }
  {
    description ⇐ "mul: Multiply a rational number by 1"
    Test ⇐ {𝕊 ·: 1‿2 assert.ShouldEqual 1‿2 Mul 1‿1}
  }
  {
    description ⇐ "mul: Multiply a rational number by 0"
    Test ⇐ {𝕊 ·: 0‿1 assert.ShouldEqual 1‿2 Mul 0‿1}
  }
  {
    description ⇐ "div: Divide two positive rational numbers"
    Test ⇐ {𝕊 ·: 3‿4 assert.ShouldEqual 1‿2 Div 2‿3}
  }
  {
    description ⇐ "div: Divide a positive rational number by a negative rational number"
    Test ⇐ {𝕊 ·: ¯3‿4 assert.ShouldEqual 1‿2 Div ¯2‿3}
  }
  {
    description ⇐ "div: Divide two negative rational numbers"
    Test ⇐ {𝕊 ·: 3‿4 assert.ShouldEqual ¯1‿2 Div ¯2‿3}
  }
  {
    description ⇐ "div: Divide a rational number by 1"
    Test ⇐ {𝕊 ·: 1‿2 assert.ShouldEqual 1‿2 Div 1‿1}
  }
  {
    description ⇐ "abs: Absolute value of a positive rational number"
    Test ⇐ {𝕊 ·: 1‿2 assert.ShouldEqual Abs 1‿2}
  }
  {
    description ⇐ "abs: Absolute value of a positive rational number with negative numerator and denominator"
    Test ⇐ {𝕊 ·: 1‿2 assert.ShouldEqual Abs ¯1‿¯2}
  }
  {
    description ⇐ "abs: Absolute value of a negative rational number"
    Test ⇐ {𝕊 ·: 1‿2 assert.ShouldEqual Abs ¯1‿2}
  }
  {
    description ⇐ "abs: Absolute value of a negative rational number with negative denominator"
    Test ⇐ {𝕊 ·: 1‿2 assert.ShouldEqual Abs 1‿¯2}
  }
  {
    description ⇐ "abs: Absolute value of zero"
    Test ⇐ {𝕊 ·: 0‿1 assert.ShouldEqual Abs 0‿1}
  }
  {
    description ⇐ "abs: Absolute value of a rational number is reduced to lowest terms"
    Test ⇐ {𝕊 ·: 1‿2 assert.ShouldEqual Abs 2‿4}
  }
  {
    description ⇐ "exprational: Raise a positive rational number to a positive integer power"
    Test ⇐ {𝕊 ·: 1‿8 assert.ShouldEqual 1‿2 Exprational 3}
  }
  {
    description ⇐ "exprational: Raise a negative rational number to a positive integer power"
    Test ⇐ {𝕊 ·: ¯1‿8 assert.ShouldEqual ¯1‿2 Exprational 3}
  }
  {
    description ⇐ "exprational: Raise a positive rational number to a negative integer power"
    Test ⇐ {𝕊 ·: 25‿9 assert.ShouldEqual 3‿5 Exprational ¯2}
  }
  {
    description ⇐ "exprational: Raise a negative rational number to an even negative integer power"
    Test ⇐ {𝕊 ·: 25‿9 assert.ShouldEqual ¯3‿5 Exprational ¯2}
  }
  {
    description ⇐ "exprational: Raise a negative rational number to an odd negative integer power"
    Test ⇐ {𝕊 ·: ¯125‿27 assert.ShouldEqual ¯3‿5 Exprational ¯3}
  }
  {
    description ⇐ "exprational: Raise zero to an integer power"
    Test ⇐ {𝕊 ·: 0‿1 assert.ShouldEqual 0‿1 Exprational 5}
  }
  {
    description ⇐ "exprational: Raise one to an integer power"
    Test ⇐ {𝕊 ·: 1‿1 assert.ShouldEqual 1‿1 Exprational 4}
  }
  {
    description ⇐ "exprational: Raise a positive rational number to the power of zero"
    Test ⇐ {𝕊 ·: 1‿1 assert.ShouldEqual 1‿2 Exprational 0}
  }
  {
    description ⇐ "exprational: Raise a negative rational number to the power of zero"
    Test ⇐ {𝕊 ·: 1‿1 assert.ShouldEqual ¯1‿2 Exprational 0}
  }
  {
    description ⇐ "expreal: Raise a real number to a positive rational number"
    Test ⇐ {𝕊 ·: 16 1e¯9 assert._shouldEqualWithin 8 Expreal 4‿3}
  }
  {
    description ⇐ "expreal: Raise a real number to a negative rational number"
    Test ⇐ {𝕊 ·: 0.3333333333333333 1e¯9 assert._shouldEqualWithin 9 Expreal ¯1‿2}
  }
  {
    description ⇐ "expreal: Raise a real number to a zero rational number"
    Test ⇐ {𝕊 ·: 1 1e¯9 assert._shouldEqualWithin 2 Expreal 0‿1}
  }
  {
    description ⇐ "reduce: Reduce a positive rational number to lowest terms"
    Test ⇐ {𝕊 ·: 1‿2 assert.ShouldEqual Reduce 2‿4}
  }
  {
    description ⇐ "reduce: Reduce places the minus sign on the numerator"
    Test ⇐ {𝕊 ·: ¯3‿4 assert.ShouldEqual Reduce 3‿¯4}
  }
  {
    description ⇐ "reduce: Reduce a negative rational number to lowest terms"
    Test ⇐ {𝕊 ·: ¯2‿3 assert.ShouldEqual Reduce ¯4‿6}
  }
  {
    description ⇐ "reduce: Reduce a rational number with a negative denominator to lowest terms"
    Test ⇐ {𝕊 ·: ¯1‿3 assert.ShouldEqual Reduce 3‿¯9}
  }
  {
    description ⇐ "reduce: Reduce zero to lowest terms"
    Test ⇐ {𝕊 ·: 0‿1 assert.ShouldEqual Reduce 0‿6}
  }
  {
    description ⇐ "reduce: Reduce an integer to lowest terms"
    Test ⇐ {𝕊 ·: ¯2‿1 assert.ShouldEqual Reduce ¯14‿7}
  }
  {
    description ⇐ "reduce: Reduce one to lowest terms"
    Test ⇐ {𝕊 ·: 1‿1 assert.ShouldEqual Reduce 13‿13}
  }
⟩
