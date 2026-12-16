⟨Distance⟩ ← •Import "hamming.bqn"

"empty strands"                   ! 0 ≡ "" Distance ""
"single letter identical strands" ! 0 ≡ "A" Distance "A"
"single letter different strands" ! 1 ≡ "G" Distance "T"
"long identical strands"          ! 0 ≡ "GGACTGAAATCTG" Distance "GGACTGAAATCTG"
"long different strands"          ! 9 ≡ "GGACGGATTCTG" Distance "AGGACGGATTCT"
"disallow first strand longer"    ! "AATG" 0∘Distance⎊1 "AAA"
"disallow second strand longer"   ! "ATA" 0∘Distance⎊1 "AGTG"
"disallow empty first strand"     ! "" 0∘Distance⎊1 "G"
"disallow empty second strand"    ! "G" 0∘Distance⎊1 ""

•Out "All tests passed"
