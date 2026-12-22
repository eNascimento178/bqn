⟨Append, Concat, _filter, Length, _map, _foldl, _foldr, Reverse⟩ ← •Import "list_ops.bqn"

"append: empty lists"                                             ! ⟨⟩ ≡ ⟨⟩ Append ⟨⟩
"append: list to empty list"                                      ! 1‿2‿3‿4 ≡ ⟨⟩ Append 1‿2‿3‿4
"append: empty list to list"                                      ! 1‿2‿3‿4 ≡ 1‿2‿3‿4 Append ⟨⟩
"append: non-empty lists"                                         ! 1‿2‿2‿3‿4‿5 ≡ 1‿2 Append 2‿3‿4‿5
"concat: empty list"                                              ! ⟨⟩ ≡ Concat ⟨⟩
"concat: list of lists"                                           ! 1‿2‿3‿4‿5‿6 ≡ Concat ⟨1‿2, ⟨3⟩, ⟨⟩, 4‿5‿6⟩
"concat: list of nested lists"                                    ! ⟨⟨1⟩, ⟨2⟩, ⟨3⟩, ⟨⟩, 4‿5‿6⟩ ≡ Concat ⟨⟨⟨1⟩, ⟨2⟩⟩, ⟨⟨3⟩⟩, ⟨⟨⟩⟩, ⟨4‿5‿6⟩⟩
"filter: empty list"                                              ! ⟨⟩ ≡ {1=2|𝕩} _filter ⟨⟩
"filter: non-empty list"                                          ! 1‿3‿5 ≡ {1=2|𝕩} _filter 1‿2‿3‿5
"length: empty list"                                              ! 0 ≡ Length ⟨⟩
"length: non-empty list"                                          ! 4 ≡ Length 1‿2‿3‿4
"map: empty list"                                                 ! ⟨⟩ ≡ {𝕩+1} _map ⟨⟩
"map: non-empty list"                                             ! 2‿4‿6‿8 ≡ {𝕩+1} _map 1‿3‿5‿7
"foldl: empty list"                                               ! 2 ≡ 2 {𝕩×𝕨} _foldl ⟨⟩
"foldl: direction independent function applied to non-empty list" ! 15 ≡ 5 {𝕩+𝕨} _foldl 1‿2‿3‿4
"foldl: direction dependent function applied to non-empty list"   ! 64 ≡ 24 {𝕩÷𝕨} _foldl 1‿2‿3‿4
"foldr: empty list"                                               ! 2 ≡ 2 {𝕩×𝕨} _foldr ⟨⟩
"foldr: direction independent function applied to non-empty list" ! 15 ≡ 5 {𝕩+𝕨} _foldr 1‿2‿3‿4
"foldr: direction dependent function applied to non-empty list"   ! 9 ≡ 24 {𝕩÷𝕨} _foldr 1‿2‿3‿4
"reverse: empty list"                                             ! ⟨⟩ ≡ Reverse ⟨⟩
"reverse: non-empty list"                                         ! 7‿5‿3‿1 ≡ Reverse 1‿3‿5‿7
"reverse: list of lists is not flattened"                         ! ⟨4‿5‿6, ⟨⟩, ⟨3⟩, 1‿2⟩ ≡ Reverse ⟨1‿2, ⟨3⟩, ⟨⟩, 4‿5‿6⟩

•Out "All tests passed"
