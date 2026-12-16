⟨Square, Total⟩ ← •Import "grains.bqn"

"grains on square 1"                              ! 1 ≡ Square 1
"grains on square 2"                              ! 2 ≡ Square 2
"grains on square 3"                              ! 4 ≡ Square 3
"grains on square 4"                              ! 8 ≡ Square 4
"grains on square 16"                             ! 32768 ≡ Square 16
"grains on square 32"                             ! 2147483648 ≡ Square 32
"grains on square 64"                             ! 9.223372036854776e18 ≡ Square 64
"square 0 is invalid"                             ! 0∘Square⎊1 0
"negative square is invalid"                      ! 0∘Square⎊1 ¯1
"square greater than 64 is invalid"               ! 0∘Square⎊1 65
"returns the total number of grains on the board" ! 1.8446744073709552e19 ≡ Total @

•Out "All tests passed"
