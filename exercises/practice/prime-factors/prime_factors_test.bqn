⟨Factors⟩ ← •Import "prime_factors.bqn"

"no factors"                        ! ⟨⟩ ≡ Factors 1
"prime number"                      ! ⟨2⟩ ≡ Factors 2
"another prime number"              ! ⟨3⟩ ≡ Factors 3
"square of a prime"                 ! 3‿3 ≡ Factors 9
"product of first prime"            ! 2‿2 ≡ Factors 4
"cube of a prime"                   ! 2‿2‿2 ≡ Factors 8
"product of second prime"           ! 3‿3‿3 ≡ Factors 27
"product of third prime"            ! 5‿5‿5‿5 ≡ Factors 625
"product of first and second prime" ! 2‿3 ≡ Factors 6
"product of primes and non-primes"  ! 2‿2‿3 ≡ Factors 12
"product of primes"                 ! 5‿17‿23‿461 ≡ Factors 901255
"factors include a large prime"     ! 11‿9539‿894119 ≡ Factors 93819012551

•Out "All tests passed"
