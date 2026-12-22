⟨Maximum_value⟩ ← •Import "knapsack.bqn"

"no items"                                ! 0 ≡ 100 Maximum_value ⟨⟩
"one item, too heavy"                     ! 0 ≡ 10 Maximum_value ⟨100‿1⟩
"five items (cannot be greedy by weight)" ! 21 ≡ 10 Maximum_value ⟨2‿5, 2‿5, 2‿5, 2‿5, 10‿21⟩
"five items (cannot be greedy by value)"  ! 80 ≡ 10 Maximum_value ⟨2‿20, 2‿20, 2‿20, 2‿20, 10‿50⟩
"example knapsack"                        ! 90 ≡ 10 Maximum_value ⟨5‿10, 4‿40, 6‿30, 4‿50⟩
"8 items"                                 ! 900 ≡ 104 Maximum_value ⟨25‿350, 35‿400, 45‿450, 5‿20, 25‿70, 3‿8, 2‿5, 2‿5⟩
"15 items"                                ! 1458 ≡ 750 Maximum_value ⟨70‿135, 73‿139, 77‿149, 80‿150, 82‿156, 87‿163, 90‿173, 94‿184, 98‿192, 106‿201, 110‿210, 113‿214, 115‿221, 118‿229, 120‿240⟩

•Out "All tests passed"
