⟨To_rna⟩ ← •Import "rna_transcription.bqn"

"Empty RNA sequence"                    ! "" ≡ To_rna ""
"RNA complement of cytosine is guanine" ! "G" ≡ To_rna "C"
"RNA complement of guanine is cytosine" ! "C" ≡ To_rna "G"
"RNA complement of thymine is adenine"  ! "A" ≡ To_rna "T"
"RNA complement of adenine is uracil"   ! "U" ≡ To_rna "A"
"RNA complement"                        ! "UGCACCAGAAUU" ≡ To_rna "ACGTGGTCTTAA"

•Out "All tests passed"
