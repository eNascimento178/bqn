⟨Is_armstrong_number⟩ ← •Import "armstrong_numbers.bqn"

"Zero is an Armstrong number"                        ! 1 ≡ Is_armstrong_number 0
"Single-digit numbers are Armstrong numbers"         ! 1 ≡ Is_armstrong_number 5
"There are no two-digit Armstrong numbers"           ! 0 ≡ Is_armstrong_number 10
"Three-digit number that is an Armstrong number"     ! 1 ≡ Is_armstrong_number 153
"Three-digit number that is not an Armstrong number" ! 0 ≡ Is_armstrong_number 100
"Four-digit number that is an Armstrong number"      ! 1 ≡ Is_armstrong_number 9474
"Four-digit number that is not an Armstrong number"  ! 0 ≡ Is_armstrong_number 9475
"Seven-digit number that is an Armstrong number"     ! 1 ≡ Is_armstrong_number 9926315
"Seven-digit number that is not an Armstrong number" ! 0 ≡ Is_armstrong_number 9926314

•Out "All tests passed"
