⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Real, Imaginary, Add, Sub, Mul, Div, Abs, Conjugate, Exp⟩ ← •Import "complex_numbers.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Real part of a purely real number"
    Test ⇐ {𝕊 ·: 1 1e¯9 assert._shouldEqualWithin Real 1‿0}
  }
  {
    description ⇐ "Real part of a purely imaginary number"
    Test ⇐ {𝕊 ·: 0 1e¯9 assert._shouldEqualWithin Real 0‿1}
  }
  {
    description ⇐ "Real part of a number with real and imaginary part"
    Test ⇐ {𝕊 ·: 1 1e¯9 assert._shouldEqualWithin Real 1‿2}
  }
  {
    description ⇐ "Imaginary part of a purely real number"
    Test ⇐ {𝕊 ·: 0 1e¯9 assert._shouldEqualWithin Imaginary 1‿0}
  }
  {
    description ⇐ "Imaginary part of a purely imaginary number"
    Test ⇐ {𝕊 ·: 1 1e¯9 assert._shouldEqualWithin Imaginary 0‿1}
  }
  {
    description ⇐ "Imaginary part of a number with real and imaginary part"
    Test ⇐ {𝕊 ·: 2 1e¯9 assert._shouldEqualWithin Imaginary 1‿2}
  }
  {
    description ⇐ "Imaginary unit"
    Test ⇐ {𝕊 ·: ¯1‿0 1e¯9 assert._shouldEqualWithin (0‿1) Mul 0‿1}
  }
  {
    description ⇐ "Add purely real numbers"
    Test ⇐ {𝕊 ·: 3‿0 1e¯9 assert._shouldEqualWithin (1‿0) Add 2‿0}
  }
  {
    description ⇐ "Add purely imaginary numbers"
    Test ⇐ {𝕊 ·: 0‿3 1e¯9 assert._shouldEqualWithin (0‿1) Add 0‿2}
  }
  {
    description ⇐ "Add numbers with real and imaginary part"
    Test ⇐ {𝕊 ·: 4‿6 1e¯9 assert._shouldEqualWithin (1‿2) Add 3‿4}
  }
  {
    description ⇐ "Subtract purely real numbers"
    Test ⇐ {𝕊 ·: ¯1‿0 1e¯9 assert._shouldEqualWithin (1‿0) Sub 2‿0}
  }
  {
    description ⇐ "Subtract purely imaginary numbers"
    Test ⇐ {𝕊 ·: 0‿¯1 1e¯9 assert._shouldEqualWithin (0‿1) Sub 0‿2}
  }
  {
    description ⇐ "Subtract numbers with real and imaginary part"
    Test ⇐ {𝕊 ·: ¯2‿¯2 1e¯9 assert._shouldEqualWithin (1‿2) Sub 3‿4}
  }
  {
    description ⇐ "Multiply purely real numbers"
    Test ⇐ {𝕊 ·: 2‿0 1e¯9 assert._shouldEqualWithin (1‿0) Mul 2‿0}
  }
  {
    description ⇐ "Multiply purely imaginary numbers"
    Test ⇐ {𝕊 ·: ¯2‿0 1e¯9 assert._shouldEqualWithin (0‿1) Mul 0‿2}
  }
  {
    description ⇐ "Multiply numbers with real and imaginary part"
    Test ⇐ {𝕊 ·: ¯5‿10 1e¯9 assert._shouldEqualWithin (1‿2) Mul 3‿4}
  }
  {
    description ⇐ "Divide purely real numbers"
    Test ⇐ {𝕊 ·: 0.5‿0 1e¯9 assert._shouldEqualWithin (1‿0) Div 2‿0}
  }
  {
    description ⇐ "Divide purely imaginary numbers"
    Test ⇐ {𝕊 ·: 0.5‿0 1e¯9 assert._shouldEqualWithin (0‿1) Div 0‿2}
  }
  {
    description ⇐ "Divide numbers with real and imaginary part"
    Test ⇐ {𝕊 ·: 0.44‿0.08 1e¯9 assert._shouldEqualWithin (1‿2) Div 3‿4}
  }
  {
    description ⇐ "Absolute value of a positive purely real number"
    Test ⇐ {𝕊 ·: 5 1e¯9 assert._shouldEqualWithin Abs 5‿0}
  }
  {
    description ⇐ "Absolute value of a negative purely real number"
    Test ⇐ {𝕊 ·: 5 1e¯9 assert._shouldEqualWithin Abs ¯5‿0}
  }
  {
    description ⇐ "Absolute value of a purely imaginary number with positive imaginary part"
    Test ⇐ {𝕊 ·: 5 1e¯9 assert._shouldEqualWithin Abs 0‿5}
  }
  {
    description ⇐ "Absolute value of a purely imaginary number with negative imaginary part"
    Test ⇐ {𝕊 ·: 5 1e¯9 assert._shouldEqualWithin Abs 0‿¯5}
  }
  {
    description ⇐ "Absolute value of a number with real and imaginary part"
    Test ⇐ {𝕊 ·: 5 1e¯9 assert._shouldEqualWithin Abs 3‿4}
  }
  {
    description ⇐ "Conjugate a purely real number"
    Test ⇐ {𝕊 ·: 5‿0 1e¯9 assert._shouldEqualWithin Conjugate 5‿0}
  }
  {
    description ⇐ "Conjugate a purely imaginary number"
    Test ⇐ {𝕊 ·: 0‿¯5 1e¯9 assert._shouldEqualWithin Conjugate 0‿5}
  }
  {
    description ⇐ "Conjugate a number with real and imaginary part"
    Test ⇐ {𝕊 ·: 1‿¯1 1e¯9 assert._shouldEqualWithin Conjugate 1‿1}
  }
  {
    description ⇐ "Euler's identity/formula"
    Test ⇐ {𝕊 ·: ¯1‿0 1e¯9 assert._shouldEqualWithin Exp 0‿π}
  }
  {
    description ⇐ "Exponential of 0"
    Test ⇐ {𝕊 ·: 1‿0 1e¯9 assert._shouldEqualWithin Exp 0‿0}
  }
  {
    description ⇐ "Exponential of a purely real number"
    Test ⇐ {𝕊 ·: (⋆1)‿0 1e¯9 assert._shouldEqualWithin Exp 1‿0}
  }
  {
    description ⇐ "Exponential of a number with real and imaginary part"
    Test ⇐ {𝕊 ·: ¯2‿0 1e¯9 assert._shouldEqualWithin Exp (⋆⁼2)‿π}
  }
  {
    description ⇐ "Exponential resulting in a number with real and imaginary part"
    Test ⇐ {𝕊 ·: 1‿1 1e¯9 assert._shouldEqualWithin Exp (2÷˜⋆⁼2)‿(π÷4)}
  }
  {
    description ⇐ "Add real number to complex number"
    Test ⇐ {𝕊 ·: 6‿2 1e¯9 assert._shouldEqualWithin (1‿2) Add 5}
  }
  {
    description ⇐ "Add complex number to real number"
    Test ⇐ {𝕊 ·: 6‿2 1e¯9 assert._shouldEqualWithin (5) Add 1‿2}
  }
  {
    description ⇐ "Subtract real number from complex number"
    Test ⇐ {𝕊 ·: 1‿7 1e¯9 assert._shouldEqualWithin (5‿7) Sub 4}
  }
  {
    description ⇐ "Subtract complex number from real number"
    Test ⇐ {𝕊 ·: ¯1‿¯7 1e¯9 assert._shouldEqualWithin (4) Sub 5‿7}
  }
  {
    description ⇐ "Multiply complex number by real number"
    Test ⇐ {𝕊 ·: 10‿25 1e¯9 assert._shouldEqualWithin (2‿5) Mul 5}
  }
  {
    description ⇐ "Multiply real number by complex number"
    Test ⇐ {𝕊 ·: 10‿25 1e¯9 assert._shouldEqualWithin (5) Mul 2‿5}
  }
  {
    description ⇐ "Divide complex number by real number"
    Test ⇐ {𝕊 ·: 1‿10 1e¯9 assert._shouldEqualWithin (10‿100) Div 10}
  }
  {
    description ⇐ "Divide real number by complex number"
    Test ⇐ {𝕊 ·: 2.5‿¯2.5 1e¯9 assert._shouldEqualWithin (5) Div 1‿1}
  }
⟩
