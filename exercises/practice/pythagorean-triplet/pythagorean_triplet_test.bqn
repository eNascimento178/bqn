⟨Triplets_with_sum⟩ ← •Import "pythagorean_triplet.bqn"

"triplets whose sum is 12"      ! ⟨3‿4‿5⟩ ≡ Triplets_with_sum 12
"triplets whose sum is 108"     ! ⟨27‿36‿45⟩ ≡ Triplets_with_sum 108
"triplets whose sum is 1000"    ! ⟨200‿375‿425⟩ ≡ Triplets_with_sum 1000
"no matching triplets for 1001" ! ⟨⟩ ≡ Triplets_with_sum 1001
"returns all matching triplets" ! ⟨9‿40‿41, 15‿36‿39⟩ ≡ Triplets_with_sum 90
"several matching triplets"     ! ⟨40‿399‿401, 56‿390‿394, 105‿360‿375, 120‿350‿370, 140‿336‿364, 168‿315‿357, 210‿280‿350, 240‿252‿348⟩ ≡ Triplets_with_sum 840
"triplets for large number"     ! ⟨1200‿14375‿14425, 1875‿14000‿14125, 5000‿12000‿13000, 6000‿11250‿12750, 7500‿10000‿12500⟩ ≡ Triplets_with_sum 30000

•Out "All tests passed"
