⟨Measure⟩ ← •Import "two_bucket.bqn"

"Measure using bucket one of size 3 and bucket two of size 5 - start with bucket one"                         ! ⟨4, "one", 5⟩ ≡ Measure ⟨3, 5, 1, "one"⟩
"Measure using bucket one of size 3 and bucket two of size 5 - start with bucket two"                         ! ⟨8, "two", 3⟩ ≡ Measure ⟨3, 5, 1, "two"⟩
"Measure using bucket one of size 7 and bucket two of size 11 - start with bucket one"                        ! ⟨14, "one", 11⟩ ≡ Measure ⟨7, 11, 2, "one"⟩
"Measure using bucket one of size 7 and bucket two of size 11 - start with bucket two"                        ! ⟨18, "two", 7⟩ ≡ Measure ⟨7, 11, 2, "two"⟩
"Measure one step using bucket one of size 1 and bucket two of size 3 - start with bucket two"                ! ⟨1, "two", 0⟩ ≡ Measure ⟨1, 3, 3, "two"⟩
"Measure using bucket one of size 2 and bucket two of size 3 - start with bucket one and end with bucket two" ! ⟨2, "two", 2⟩ ≡ Measure ⟨2, 3, 3, "one"⟩
"Measure using bucket one much bigger than bucket two"                                                        ! ⟨6, "one", 1⟩ ≡ Measure ⟨5, 1, 2, "one"⟩
"Measure using bucket one much smaller than bucket two"                                                       ! ⟨6, "two", 0⟩ ≡ Measure ⟨3, 15, 9, "one"⟩
"Not possible to reach the goal"                                                                              ! 0∘Measure⎊1 ⟨6, 15, 5, "one"⟩
"With the same buckets but a different goal, then it is possible"                                             ! ⟨10, "two", 0⟩ ≡ Measure ⟨6, 15, 9, "one"⟩
"Goal larger than both buckets is impossible"                                                                 ! 0∘Measure⎊1 ⟨5, 7, 8, "one"⟩

•Out "All tests passed"
