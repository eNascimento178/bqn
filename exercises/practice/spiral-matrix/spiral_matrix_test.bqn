⟨Spiral_matrix⟩ ← •Import "spiral_matrix.bqn"

"empty spiral"     ! (0‿0⥊0) ≡ Spiral_matrix 0
"trivial spiral"   ! (>⟨⟨1⟩⟩) ≡ Spiral_matrix 1
"spiral of size 2" ! (>⟨1‿2, 4‿3⟩) ≡ Spiral_matrix 2
"spiral of size 3" ! (>⟨1‿2‿3, 8‿9‿4, 7‿6‿5⟩) ≡ Spiral_matrix 3
"spiral of size 4" ! (>⟨1‿2‿3‿4, 12‿13‿14‿5, 11‿16‿15‿6, 10‿9‿8‿7⟩) ≡ Spiral_matrix 4
"spiral of size 5" ! (>⟨1‿2‿3‿4‿5, 16‿17‿18‿19‿6, 15‿24‿25‿20‿7, 14‿23‿22‿21‿8, 13‿12‿11‿10‿9⟩) ≡ Spiral_matrix 5

•Out "All tests passed"
