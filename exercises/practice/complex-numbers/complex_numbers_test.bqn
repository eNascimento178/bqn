⟨Real, Imaginary, Add, Sub, Mul, Div, Abs, Conjugate, Exp⟩ ← •Import "complex_numbers.bqn"

"Real part of a purely real number"                                        ! 1e¯9 > | 1 - Real 1‿0
"Real part of a purely imaginary number"                                   ! 1e¯9 > | 0 - Real 0‿1
"Real part of a number with real and imaginary part"                       ! 1e¯9 > | 1 - Real 1‿2
"Imaginary part of a purely real number"                                   ! 1e¯9 > | 0 - Imaginary 1‿0
"Imaginary part of a purely imaginary number"                              ! 1e¯9 > | 1 - Imaginary 0‿1
"Imaginary part of a number with real and imaginary part"                  ! 1e¯9 > | 2 - Imaginary 1‿2
"Imaginary unit"                                                           ! ∧´1e¯9 > | (¯1‿0) - (0‿1) Mul 0‿1
"Add purely real numbers"                                                  ! ∧´1e¯9 > | (3‿0) - (1‿0) Add 2‿0
"Add purely imaginary numbers"                                             ! ∧´1e¯9 > | (0‿3) - (0‿1) Add 0‿2
"Add numbers with real and imaginary part"                                 ! ∧´1e¯9 > | (4‿6) - (1‿2) Add 3‿4
"Subtract purely real numbers"                                             ! ∧´1e¯9 > | (¯1‿0) - (1‿0) Sub 2‿0
"Subtract purely imaginary numbers"                                        ! ∧´1e¯9 > | (0‿¯1) - (0‿1) Sub 0‿2
"Subtract numbers with real and imaginary part"                            ! ∧´1e¯9 > | (¯2‿¯2) - (1‿2) Sub 3‿4
"Multiply purely real numbers"                                             ! ∧´1e¯9 > | (2‿0) - (1‿0) Mul 2‿0
"Multiply purely imaginary numbers"                                        ! ∧´1e¯9 > | (¯2‿0) - (0‿1) Mul 0‿2
"Multiply numbers with real and imaginary part"                            ! ∧´1e¯9 > | (¯5‿10) - (1‿2) Mul 3‿4
"Divide purely real numbers"                                               ! ∧´1e¯9 > | (0.5‿0) - (1‿0) Div 2‿0
"Divide purely imaginary numbers"                                          ! ∧´1e¯9 > | (0.5‿0) - (0‿1) Div 0‿2
"Divide numbers with real and imaginary part"                              ! ∧´1e¯9 > | (0.44‿0.08) - (1‿2) Div 3‿4
"Absolute value of a positive purely real number"                          ! 1e¯9 > | 5 - Abs 5‿0
"Absolute value of a negative purely real number"                          ! 1e¯9 > | 5 - Abs ¯5‿0
"Absolute value of a purely imaginary number with positive imaginary part" ! 1e¯9 > | 5 - Abs 0‿5
"Absolute value of a purely imaginary number with negative imaginary part" ! 1e¯9 > | 5 - Abs 0‿¯5
"Absolute value of a number with real and imaginary part"                  ! 1e¯9 > | 5 - Abs 3‿4
"Conjugate a purely real number"                                           ! ∧´1e¯9 > | (5‿0) - Conjugate 5‿0
"Conjugate a purely imaginary number"                                      ! ∧´1e¯9 > | (0‿¯5) - Conjugate 0‿5
"Conjugate a number with real and imaginary part"                          ! ∧´1e¯9 > | (1‿¯1) - Conjugate 1‿1
"Euler's identity/formula"                                                 ! ∧´1e¯9 > | (¯1‿0) - Exp 0‿π
"Exponential of 0"                                                         ! ∧´1e¯9 > | (1‿0) - Exp 0‿0
"Exponential of a purely real number"                                      ! ∧´1e¯9 > | ((⋆1)‿0) - Exp 1‿0
"Exponential of a number with real and imaginary part"                     ! ∧´1e¯9 > | (¯2‿0) - Exp (⋆⁼2)‿π
"Exponential resulting in a number with real and imaginary part"           ! ∧´1e¯9 > | (1‿1) - Exp (2÷˜⋆⁼2)‿(π÷4)
"Add real number to complex number"                                        ! ∧´1e¯9 > | (6‿2) - (1‿2) Add 5
"Add complex number to real number"                                        ! ∧´1e¯9 > | (6‿2) - (5) Add 1‿2
"Subtract real number from complex number"                                 ! ∧´1e¯9 > | (1‿7) - (5‿7) Sub 4
"Subtract complex number from real number"                                 ! ∧´1e¯9 > | (¯1‿¯7) - (4) Sub 5‿7
"Multiply complex number by real number"                                   ! ∧´1e¯9 > | (10‿25) - (2‿5) Mul 5
"Multiply real number by complex number"                                   ! ∧´1e¯9 > | (10‿25) - (5) Mul 2‿5
"Divide complex number by real number"                                     ! ∧´1e¯9 > | (1‿10) - (10‿100) Div 10
"Divide real number by complex number"                                     ! ∧´1e¯9 > | (2.5‿¯2.5) - (5) Div 1‿1

•Out "All tests passed"
