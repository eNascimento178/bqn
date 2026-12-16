⟨Equilateral, Isosceles, Scalene⟩ ← •Import "triangle.bqn"

"equilateral: all sides are equal"                    ! 1 ≡ Equilateral 2‿2‿2
"equilateral: any side is unequal"                    ! 0 ≡ Equilateral 2‿3‿2
"equilateral: no sides are equal"                     ! 0 ≡ Equilateral 5‿4‿6
"equilateral: all zero sides is not a triangle"       ! 0 ≡ Equilateral 0‿0‿0
"equilateral: sides may be floats"                    ! 1 ≡ Equilateral 0.5‿0.5‿0.5
"isosceles: last two sides are equal"                 ! 1 ≡ Isosceles 3‿4‿4
"isosceles: first two sides are equal"                ! 1 ≡ Isosceles 4‿4‿3
"isosceles: first and last sides are equal"           ! 1 ≡ Isosceles 4‿3‿4
"isosceles: equilateral triangles are also isosceles" ! 1 ≡ Isosceles 4‿4‿4
"isosceles: no sides are equal"                       ! 0 ≡ Isosceles 2‿3‿4
"isosceles: first triangle inequality violation"      ! 0 ≡ Isosceles 1‿1‿3
"isosceles: second triangle inequality violation"     ! 0 ≡ Isosceles 1‿3‿1
"isosceles: third triangle inequality violation"      ! 0 ≡ Isosceles 3‿1‿1
"isosceles: sides may be floats"                      ! 1 ≡ Isosceles 0.5‿0.4‿0.5
"scalene: no sides are equal"                         ! 1 ≡ Scalene 5‿4‿6
"scalene: all sides are equal"                        ! 0 ≡ Scalene 4‿4‿4
"scalene: first and second sides are equal"           ! 0 ≡ Scalene 4‿4‿3
"scalene: first and third sides are equal"            ! 0 ≡ Scalene 3‿4‿3
"scalene: second and third sides are equal"           ! 0 ≡ Scalene 4‿3‿3
"scalene: may not violate triangle inequality"        ! 0 ≡ Scalene 7‿3‿2
"scalene: sides may be floats"                        ! 1 ≡ Scalene 0.5‿0.4‿0.6

•Out "All tests passed"
