⟨Tree_from_traversals⟩ ← •Import "satellite.bqn"

"Empty tree"                                    ! ⟨⟩ ≡ "" Tree_from_traversals ""
"Tree with one item"                            ! ⟨'a', ⟨⟩, ⟨⟩⟩ ≡ "a" Tree_from_traversals "a"
"Tree with many items"                          ! ⟨'a', ⟨'i', ⟨⟩, ⟨⟩⟩, ⟨'x', ⟨'f', ⟨⟩, ⟨⟩⟩, ⟨'r', ⟨⟩, ⟨⟩⟩⟩⟩ ≡ "aixfr" Tree_from_traversals "iafxr"
"Reject traversals of different length"         ! "ab" 0∘Tree_from_traversals⎊1 "bar"
"Reject inconsistent traversals of same length" ! "xyz" 0∘Tree_from_traversals⎊1 "abc"
"Reject traversals with repeated items"         ! "aba" 0∘Tree_from_traversals⎊1 "baa"
"A degenerate binary tree"                      ! ⟨'a', ⟨'b', ⟨'c', ⟨'d', ⟨⟩, ⟨⟩⟩, ⟨⟩⟩, ⟨⟩⟩, ⟨⟩⟩ ≡ "abcd" Tree_from_traversals "dcba"
"Another degenerate binary tree"                ! ⟨'a', ⟨⟩, ⟨'b', ⟨⟩, ⟨'c', ⟨⟩, ⟨'d', ⟨⟩, ⟨⟩⟩⟩⟩⟩ ≡ "abcd" Tree_from_traversals "abcd"
"Tree with many more items"                     ! ⟨'a', ⟨'b', ⟨'d', ⟨'g', ⟨⟩, ⟨⟩⟩, ⟨'h', ⟨⟩, ⟨⟩⟩⟩, ⟨⟩⟩, ⟨'c', ⟨'e', ⟨⟩, ⟨⟩⟩, ⟨'f', ⟨'i', ⟨⟩, ⟨⟩⟩, ⟨⟩⟩⟩⟩ ≡ "abdghcefi" Tree_from_traversals "gdhbaecif"

•Out "All tests passed"
