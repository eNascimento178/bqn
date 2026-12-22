⟨Prime⟩ ← •Import "nth_prime.bqn"

"first prime"              ! 2 ≡ Prime 1
"second prime"             ! 3 ≡ Prime 2
"sixth prime"              ! 13 ≡ Prime 6
"big prime"                ! 104743 ≡ Prime 10001
"there is no zeroth prime" ! 0∘Prime⎊1 0

•Out "All tests passed"
