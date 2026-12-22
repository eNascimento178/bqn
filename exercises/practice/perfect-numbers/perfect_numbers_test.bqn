⟨Classify⟩ ← •Import "perfect_numbers.bqn"

"Smallest perfect number is classified correctly"                  ! "perfect" ≡ Classify 6
"Medium perfect number is classified correctly"                    ! "perfect" ≡ Classify 28
"Large perfect number is classified correctly"                     ! "perfect" ≡ Classify 33550336
"Smallest abundant number is classified correctly"                 ! "abundant" ≡ Classify 12
"Medium abundant number is classified correctly"                   ! "abundant" ≡ Classify 30
"Large abundant number is classified correctly"                    ! "abundant" ≡ Classify 33550335
"Perfect square abundant number is classified correctly"           ! "abundant" ≡ Classify 196
"Smallest prime deficient number is classified correctly"          ! "deficient" ≡ Classify 2
"Smallest non-prime deficient number is classified correctly"      ! "deficient" ≡ Classify 4
"Medium deficient number is classified correctly"                  ! "deficient" ≡ Classify 32
"Large deficient number is classified correctly"                   ! "deficient" ≡ Classify 33550337
"Edge case (no factors other than itself) is classified correctly" ! "deficient" ≡ Classify 1
"Zero is rejected (as it is not a positive integer)"               ! 0∘Classify⎊1 0
"Negative integer is rejected (as it is not a positive integer)"   ! 0∘Classify⎊1 ¯1

•Out "All tests passed"
