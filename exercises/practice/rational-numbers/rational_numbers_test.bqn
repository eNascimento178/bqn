⟨Add, Sub, Mul, Div, Abs, Exprational, Expreal, Reduce⟩ ← •Import "rational_numbers.bqn"

"add: Add two positive rational numbers"                                                    ! 7‿6 ≡ 1‿2 Add 2‿3
"add: Add a positive rational number and a negative rational number"                        ! ¯1‿6 ≡ 1‿2 Add ¯2‿3
"add: Add two negative rational numbers"                                                    ! ¯7‿6 ≡ ¯1‿2 Add ¯2‿3
"add: Add a rational number to its additive inverse"                                        ! 0‿1 ≡ 1‿2 Add ¯1‿2
"sub: Subtract two positive rational numbers"                                               ! ¯1‿6 ≡ 1‿2 Sub 2‿3
"sub: Subtract a positive rational number and a negative rational number"                   ! 7‿6 ≡ 1‿2 Sub ¯2‿3
"sub: Subtract two negative rational numbers"                                               ! 1‿6 ≡ ¯1‿2 Sub ¯2‿3
"sub: Subtract a rational number from itself"                                               ! 0‿1 ≡ 1‿2 Sub 1‿2
"mul: Multiply two positive rational numbers"                                               ! 1‿3 ≡ 1‿2 Mul 2‿3
"mul: Multiply a negative rational number by a positive rational number"                    ! ¯1‿3 ≡ ¯1‿2 Mul 2‿3
"mul: Multiply two negative rational numbers"                                               ! 1‿3 ≡ ¯1‿2 Mul ¯2‿3
"mul: Multiply a rational number by its reciprocal"                                         ! 1‿1 ≡ 1‿2 Mul 2‿1
"mul: Multiply a rational number by 1"                                                      ! 1‿2 ≡ 1‿2 Mul 1‿1
"mul: Multiply a rational number by 0"                                                      ! 0‿1 ≡ 1‿2 Mul 0‿1
"div: Divide two positive rational numbers"                                                 ! 3‿4 ≡ 1‿2 Div 2‿3
"div: Divide a positive rational number by a negative rational number"                      ! ¯3‿4 ≡ 1‿2 Div ¯2‿3
"div: Divide two negative rational numbers"                                                 ! 3‿4 ≡ ¯1‿2 Div ¯2‿3
"div: Divide a rational number by 1"                                                        ! 1‿2 ≡ 1‿2 Div 1‿1
"abs: Absolute value of a positive rational number"                                         ! 1‿2 ≡ Abs 1‿2
"abs: Absolute value of a positive rational number with negative numerator and denominator" ! 1‿2 ≡ Abs ¯1‿¯2
"abs: Absolute value of a negative rational number"                                         ! 1‿2 ≡ Abs ¯1‿2
"abs: Absolute value of a negative rational number with negative denominator"               ! 1‿2 ≡ Abs 1‿¯2
"abs: Absolute value of zero"                                                               ! 0‿1 ≡ Abs 0‿1
"abs: Absolute value of a rational number is reduced to lowest terms"                       ! 1‿2 ≡ Abs 2‿4
"exprational: Raise a positive rational number to a positive integer power"                 ! 1‿8 ≡ 1‿2 Exprational 3
"exprational: Raise a negative rational number to a positive integer power"                 ! ¯1‿8 ≡ ¯1‿2 Exprational 3
"exprational: Raise a positive rational number to a negative integer power"                 ! 25‿9 ≡ 3‿5 Exprational ¯2
"exprational: Raise a negative rational number to an even negative integer power"           ! 25‿9 ≡ ¯3‿5 Exprational ¯2
"exprational: Raise a negative rational number to an odd negative integer power"            ! ¯125‿27 ≡ ¯3‿5 Exprational ¯3
"exprational: Raise zero to an integer power"                                               ! 0‿1 ≡ 0‿1 Exprational 5
"exprational: Raise one to an integer power"                                                ! 1‿1 ≡ 1‿1 Exprational 4
"exprational: Raise a positive rational number to the power of zero"                        ! 1‿1 ≡ 1‿2 Exprational 0
"exprational: Raise a negative rational number to the power of zero"                        ! 1‿1 ≡ ¯1‿2 Exprational 0
"expreal: Raise a real number to a positive rational number"                                ! 1e¯9 > | 16 - 8 Expreal 4‿3
"expreal: Raise a real number to a negative rational number"                                ! 1e¯9 > | 0.3333333333333333 - 9 Expreal ¯1‿2
"expreal: Raise a real number to a zero rational number"                                    ! 1e¯9 > | 1 - 2 Expreal 0‿1
"reduce: Reduce a positive rational number to lowest terms"                                 ! 1‿2 ≡ Reduce 2‿4
"reduce: Reduce places the minus sign on the numerator"                                     ! ¯3‿4 ≡ Reduce 3‿¯4
"reduce: Reduce a negative rational number to lowest terms"                                 ! ¯2‿3 ≡ Reduce ¯4‿6
"reduce: Reduce a rational number with a negative denominator to lowest terms"              ! ¯1‿3 ≡ Reduce 3‿¯9
"reduce: Reduce zero to lowest terms"                                                       ! 0‿1 ≡ Reduce 0‿6
"reduce: Reduce an integer to lowest terms"                                                 ! ¯2‿1 ≡ Reduce ¯14‿7
"reduce: Reduce one to lowest terms"                                                        ! 1‿1 ≡ Reduce 13‿13

•Out "All tests passed"
