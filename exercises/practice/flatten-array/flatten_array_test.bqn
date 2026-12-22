⟨Flatten⟩ ← •Import "flatten_array.bqn"

"empty"                                                                                ! ⟨⟩ ≡ Flatten ⟨⟩
"no nesting"                                                                           ! 0‿1‿2 ≡ Flatten 0‿1‿2
"flattens a nested array"                                                              ! ⟨⟩ ≡ Flatten ⟨⟨⟨⟩⟩⟩
"flattens array with just integers present"                                            ! 1‿2‿3‿4‿5‿6‿7‿8 ≡ Flatten ⟨1, 2‿3‿4‿5‿6‿7, 8⟩
"5 level nesting"                                                                      ! 0‿2‿2‿3‿8‿100‿4‿50‿¯2 ≡ Flatten ⟨0, 2, ⟨2‿3, 8, 100, 4, ⟨⟨⟨50⟩⟩⟩⟩, ¯2⟩
"6 level nesting"                                                                      ! 1‿2‿3‿4‿5‿6‿7‿8 ≡ Flatten ⟨1, ⟨2, ⟨⟨3⟩⟩, ⟨4, ⟨⟨5⟩⟩⟩, 6, 7⟩, 8⟩
"null values are omitted from the final result"                                        ! 1‿2 ≡ Flatten ⟨1, 2, @⟩
"consecutive null values at the front of the array are omitted from the final result"  ! ⟨3⟩ ≡ Flatten ⟨@, @, 3⟩
"consecutive null values in the middle of the array are omitted from the final result" ! 1‿4 ≡ Flatten ⟨1, @, @, 4⟩
"6 level nested array with null values"                                                ! 0‿2‿2‿3‿8‿100‿¯2 ≡ Flatten ⟨0, 2, ⟨2‿3, 8, ⟨⟨100⟩⟩, @, ⟨⟨@⟩⟩⟩, ¯2⟩
"all values in nested array are null"                                                  ! ⟨⟩ ≡ Flatten ⟨@, ⟨⟨⟨@⟩⟩⟩, @, @, ⟨⟨@, @⟩, @⟩, @⟩

•Out "All tests passed"
