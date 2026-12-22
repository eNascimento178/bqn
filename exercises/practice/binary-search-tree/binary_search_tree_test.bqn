⟨Data, Sorted_data⟩ ← •Import "binary_search_tree.bqn"

"data: data is retained"                                      ! ⟨4, ⟨⟩, ⟨⟩⟩ ≡ Data ⟨4⟩
"data: smaller number at left node"                           ! ⟨4, ⟨2, ⟨⟩, ⟨⟩⟩, ⟨⟩⟩ ≡ Data 4‿2
"data: same number at left node"                              ! ⟨4, ⟨4, ⟨⟩, ⟨⟩⟩, ⟨⟩⟩ ≡ Data 4‿4
"data: greater number at right node"                          ! ⟨4, ⟨⟩, ⟨5, ⟨⟩, ⟨⟩⟩⟩ ≡ Data 4‿5
"data: can create complex tree"                               ! ⟨4, ⟨2, ⟨1, ⟨⟩, ⟨⟩⟩, ⟨3, ⟨⟩, ⟨⟩⟩⟩, ⟨6, ⟨5, ⟨⟩, ⟨⟩⟩, ⟨7, ⟨⟩, ⟨⟩⟩⟩⟩ ≡ Data 4‿2‿6‿1‿3‿5‿7
"sortedData: can sort single number"                          ! ⟨2⟩ ≡ Sorted_data ⟨2⟩
"sortedData: can sort if second number is smaller than first" ! 1‿2 ≡ Sorted_data 2‿1
"sortedData: can sort if second number is same as first"      ! 2‿2 ≡ Sorted_data 2‿2
"sortedData: can sort if second number is greater than first" ! 2‿3 ≡ Sorted_data 2‿3
"sortedData: can sort complex tree"                           ! 1‿2‿3‿5‿6‿7 ≡ Sorted_data 2‿1‿3‿6‿7‿5

•Out "All tests passed"
