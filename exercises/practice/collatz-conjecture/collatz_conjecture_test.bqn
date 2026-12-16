⟨Steps⟩ ← •Import "collatz_conjecture.bqn"

"zero steps for one"                 ! 0 ≡ Steps 1
"divide if even"                     ! 4 ≡ Steps 16
"even and odd steps"                 ! 9 ≡ Steps 12
"large number of even and odd steps" ! 152 ≡ Steps 1000000
"zero is an error"                   ! 0∘Steps⎊1 0
"negative value is an error"         ! 0∘Steps⎊1 ¯15

•Out "All tests passed"
