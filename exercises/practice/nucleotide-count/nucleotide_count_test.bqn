⟨Nucleotide_counts⟩ ← •Import "nucleotide_count.bqn"

"empty strand"                                       ! 0‿0‿0‿0 ≡ Nucleotide_counts ""
"can count one nucleotide in single-character input" ! 0‿0‿1‿0 ≡ Nucleotide_counts "G"
"strand with repeated nucleotide"                    ! 0‿0‿7‿0 ≡ Nucleotide_counts "GGGGGGG"
"strand with multiple nucleotides"                   ! 20‿12‿17‿21 ≡ Nucleotide_counts "AGCTTTTCATTCTGACTGCAACGGGCAATATGTCTCTGTGTGGATTAAAAAAAGAGTGTCTGATAGCAGC"
"strand with invalid nucleotides"                    ! 0∘Nucleotide_counts⎊1 "AGXXACT"

•Out "All tests passed"
