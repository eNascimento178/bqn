⟨Find⟩ ← •Import "binary_search.bqn"

"finds a value in an array with one element"                   ! 0 ≡ ⟨6⟩ Find 6
"finds a value in the middle of an array"                      ! 3 ≡ 1‿3‿4‿6‿8‿9‿11 Find 6
"finds a value at the beginning of an array"                   ! 0 ≡ 1‿3‿4‿6‿8‿9‿11 Find 1
"finds a value at the end of an array"                         ! 6 ≡ 1‿3‿4‿6‿8‿9‿11 Find 11
"finds a value in an array of odd length"                      ! 9 ≡ 1‿3‿5‿8‿13‿21‿34‿55‿89‿144‿233‿377‿634 Find 144
"finds a value in an array of even length"                     ! 5 ≡ 1‿3‿5‿8‿13‿21‿34‿55‿89‿144‿233‿377 Find 21
"identifies that a value is not included in the array"         ! 1‿3‿4‿6‿8‿9‿11 0∘Find⎊1 7
"a value smaller than the array's smallest value is not found" ! 1‿3‿4‿6‿8‿9‿11 0∘Find⎊1 0
"a value larger than the array's largest value is not found"   ! 1‿3‿4‿6‿8‿9‿11 0∘Find⎊1 13
"nothing is found in an empty array"                           ! ⟨⟩ 0∘Find⎊1 1
"nothing is found when the left and right bounds cross"        ! 1‿2 0∘Find⎊1 0

•Out "All tests passed"
