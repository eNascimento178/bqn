⟨Saddle_points⟩ ← •Import "saddle_points.bqn"

"Can identify single saddle point"                                                           ! ⟨2‿1⟩ ≡ Saddle_points >⟨9‿8‿7, 5‿3‿2, 6‿6‿7⟩
"Can identify that empty matrix has no saddle points"                                        ! ⟨⟩ ≡ Saddle_points >⟨⟨⟩⟩
"Can identify lack of saddle points when there are none"                                     ! ⟨⟩ ≡ Saddle_points >⟨1‿2‿3, 3‿1‿2, 2‿3‿1⟩
"Can identify multiple saddle points in a column"                                            ! ⟨1‿2, 2‿2, 3‿2⟩ ≡ Saddle_points >⟨4‿5‿4, 3‿5‿5, 1‿5‿4⟩
"Can identify multiple saddle points in a row"                                               ! ⟨2‿1, 2‿2, 2‿3⟩ ≡ Saddle_points >⟨6‿7‿8, 5‿5‿5, 7‿5‿6⟩
"Can identify saddle point in bottom right corner"                                           ! ⟨3‿3⟩ ≡ Saddle_points >⟨8‿7‿9, 6‿7‿6, 3‿2‿5⟩
"Can identify saddle points in a non square matrix"                                          ! ⟨1‿1, 1‿3⟩ ≡ Saddle_points >⟨3‿1‿3, 3‿2‿4⟩
"Can identify that saddle points in a single column matrix are those with the minimum value" ! ⟨2‿1, 4‿1⟩ ≡ Saddle_points >⟨⟨2⟩, ⟨1⟩, ⟨4⟩, ⟨1⟩⟩
"Can identify that saddle points in a single row matrix are those with the maximum value"    ! ⟨1‿2, 1‿4⟩ ≡ Saddle_points >⟨2‿5‿3‿5⟩

•Out "All tests passed"
