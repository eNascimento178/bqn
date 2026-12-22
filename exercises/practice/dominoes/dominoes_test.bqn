⟨Can_chain⟩ ← •Import "dominoes.bqn"

"empty input = empty output"         ! 1 ≡ Can_chain ⟨⟩
"singleton input = singleton output" ! 1 ≡ Can_chain ⟨1‿1⟩
"singleton that can't be chained"    ! 0 ≡ Can_chain ⟨1‿2⟩
"three elements"                     ! 1 ≡ Can_chain ⟨1‿2, 3‿1, 2‿3⟩
"can reverse dominoes"               ! 1 ≡ Can_chain ⟨1‿2, 1‿3, 2‿3⟩
"can't be chained"                   ! 0 ≡ Can_chain ⟨1‿2, 4‿1, 2‿3⟩
"disconnected - simple"              ! 0 ≡ Can_chain ⟨1‿1, 2‿2⟩
"disconnected - double loop"         ! 0 ≡ Can_chain ⟨1‿2, 2‿1, 3‿4, 4‿3⟩
"disconnected - single isolated"     ! 0 ≡ Can_chain ⟨1‿2, 2‿3, 3‿1, 4‿4⟩
"need backtrack"                     ! 1 ≡ Can_chain ⟨1‿2, 2‿3, 3‿1, 2‿4, 2‿4⟩
"separate loops"                     ! 1 ≡ Can_chain ⟨1‿2, 2‿3, 3‿1, 1‿1, 2‿2, 3‿3⟩
"nine elements"                      ! 1 ≡ Can_chain ⟨1‿2, 5‿3, 3‿1, 1‿2, 2‿4, 1‿6, 2‿3, 3‿4, 5‿6⟩
"separate three-domino loops"        ! 0 ≡ Can_chain ⟨1‿2, 2‿3, 3‿1, 4‿5, 5‿6, 6‿4⟩

•Out "All tests passed"
