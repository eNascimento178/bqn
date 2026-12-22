⟨Scores, Latest, Personal_best, Personal_top_three⟩ ← •Import "high_scores.bqn"

"List of scores"                           ! 30‿50‿20‿70 ≡ Scores 30‿50‿20‿70
"Latest score"                             ! 30 ≡ Latest 100‿0‿90‿30
"Personal best"                            ! 100 ≡ Personal_best 40‿100‿70
"Personal top three from a list of scores" ! 100‿90‿70 ≡ Personal_top_three 10‿30‿90‿30‿100‿20‿10‿0‿30‿40‿40‿70‿70
"Personal top highest to lowest"           ! 30‿20‿10 ≡ Personal_top_three 20‿10‿30
"Personal top when there is a tie"         ! 40‿40‿30 ≡ Personal_top_three 40‿20‿40‿30
"Personal top when there are less than 3"  ! 70‿30 ≡ Personal_top_three 30‿70
"Personal top when there is only one"      ! ⟨40⟩ ≡ Personal_top_three ⟨40⟩

•Out "All tests passed"
