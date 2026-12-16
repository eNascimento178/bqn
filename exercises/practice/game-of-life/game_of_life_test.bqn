⟨Tick⟩ ← •Import "game_of_life.bqn"

"empty matrix"                                      ! (0‿0⥊0) ≡ Tick 0‿0⥊0
"live cells with zero live neighbors die"           ! (>⟨0‿0‿0, 0‿0‿0, 0‿0‿0⟩) ≡ Tick >⟨0‿0‿0, 0‿1‿0, 0‿0‿0⟩
"live cells with only one live neighbor die"        ! (>⟨0‿0‿0, 0‿0‿0, 0‿0‿0⟩) ≡ Tick >⟨0‿0‿0, 0‿1‿0, 0‿1‿0⟩
"live cells with two live neighbors stay alive"     ! (>⟨0‿0‿0, 1‿0‿1, 0‿0‿0⟩) ≡ Tick >⟨1‿0‿1, 1‿0‿1, 1‿0‿1⟩
"live cells with three live neighbors stay alive"   ! (>⟨0‿0‿0, 1‿0‿0, 1‿1‿0⟩) ≡ Tick >⟨0‿1‿0, 1‿0‿0, 1‿1‿0⟩
"dead cells with three live neighbors become alive" ! (>⟨0‿0‿0, 1‿1‿0, 0‿0‿0⟩) ≡ Tick >⟨1‿1‿0, 0‿0‿0, 1‿0‿0⟩
"live cells with four or more neighbors die"        ! (>⟨1‿0‿1, 0‿0‿0, 1‿0‿1⟩) ≡ Tick >⟨1‿1‿1, 1‿1‿1, 1‿1‿1⟩
"bigger matrix"                                     ! (>⟨1‿1‿0‿1‿1‿0‿0‿0, 0‿0‿0‿0‿0‿1‿1‿0, 1‿0‿1‿1‿1‿1‿0‿1, 1‿0‿0‿0‿0‿0‿0‿1, 1‿1‿0‿0‿1‿0‿0‿1, 1‿1‿0‿1‿0‿0‿0‿1, 1‿0‿0‿0‿0‿0‿0‿0, 0‿0‿0‿0‿0‿0‿1‿1⟩) ≡ Tick >⟨1‿1‿0‿1‿1‿0‿0‿0, 1‿0‿1‿1‿0‿0‿0‿0, 1‿1‿1‿0‿0‿1‿1‿1, 0‿0‿0‿0‿0‿1‿1‿0, 1‿0‿0‿0‿1‿1‿0‿0, 1‿1‿0‿0‿0‿1‿1‿1, 0‿0‿1‿0‿1‿0‿0‿1, 1‿0‿0‿0‿0‿0‿1‿1⟩

•Out "All tests passed"
