⟨Smallest, Largest⟩ ← •Import "palindrome_products.bqn"

"smallest: find the smallest palindrome from single digit factors"  ! ⟨1, ⟨1‿1⟩⟩ ≡ 1 Smallest 9
"largest: find the largest palindrome from single digit factors"    ! ⟨9, ⟨1‿9, 3‿3⟩⟩ ≡ 1 Largest 9
"smallest: find the smallest palindrome from double digit factors"  ! ⟨121, ⟨11‿11⟩⟩ ≡ 10 Smallest 99
"largest: find the largest palindrome from double digit factors"    ! ⟨9009, ⟨91‿99⟩⟩ ≡ 10 Largest 99
"smallest: find the smallest palindrome from triple digit factors"  ! ⟨10201, ⟨101‿101⟩⟩ ≡ 100 Smallest 999
"largest: find the largest palindrome from triple digit factors"    ! ⟨906609, ⟨913‿993⟩⟩ ≡ 100 Largest 999
"smallest: find the smallest palindrome from four digit factors"    ! ⟨1002001, ⟨1001‿1001⟩⟩ ≡ 1000 Smallest 9999
"largest: find the largest palindrome from four digit factors"      ! ⟨99000099, ⟨9901‿9999⟩⟩ ≡ 1000 Largest 9999
"smallest: empty result for smallest if no palindrome in the range" ! ⟨@, ⟨⟩⟩ ≡ 1002 Smallest 1003
"largest: empty result for largest if no palindrome in the range"   ! ⟨@, ⟨⟩⟩ ≡ 15 Largest 15
"smallest: error result for smallest if min is more than max"       ! 10000 0∘Smallest⎊1 1
"largest: error result for largest if min is more than max"         ! 2 0∘Largest⎊1 1
"smallest: smallest product does not use the smallest factor"       ! ⟨10988901, ⟨3297‿3333⟩⟩ ≡ 3215 Smallest 4000

•Out "All tests passed"
