⟨Create, Move⟩ ← •Import "robot_simulator.bqn"

"create: at origin facing north"            ! ⟨0‿0, "north"⟩ ≡ Create ⟨0‿0, "north"⟩
"create: at negative position facing south" ! ⟨¯1‿¯1, "south"⟩ ≡ Create ⟨¯1‿¯1, "south"⟩
"move: changes north to east"               ! ⟨0‿0, "east"⟩ ≡ ⟨0‿0, "north"⟩ Move "R"
"move: changes east to south"               ! ⟨0‿0, "south"⟩ ≡ ⟨0‿0, "east"⟩ Move "R"
"move: changes south to west"               ! ⟨0‿0, "west"⟩ ≡ ⟨0‿0, "south"⟩ Move "R"
"move: changes west to north"               ! ⟨0‿0, "north"⟩ ≡ ⟨0‿0, "west"⟩ Move "R"
"move: changes north to west"               ! ⟨0‿0, "west"⟩ ≡ ⟨0‿0, "north"⟩ Move "L"
"move: changes west to south"               ! ⟨0‿0, "south"⟩ ≡ ⟨0‿0, "west"⟩ Move "L"
"move: changes south to east"               ! ⟨0‿0, "east"⟩ ≡ ⟨0‿0, "south"⟩ Move "L"
"move: changes east to north"               ! ⟨0‿0, "north"⟩ ≡ ⟨0‿0, "east"⟩ Move "L"
"move: facing north increments Y"           ! ⟨0‿1, "north"⟩ ≡ ⟨0‿0, "north"⟩ Move "A"
"move: facing south decrements Y"           ! ⟨0‿¯1, "south"⟩ ≡ ⟨0‿0, "south"⟩ Move "A"
"move: facing east increments X"            ! ⟨1‿0, "east"⟩ ≡ ⟨0‿0, "east"⟩ Move "A"
"move: facing west decrements X"            ! ⟨¯1‿0, "west"⟩ ≡ ⟨0‿0, "west"⟩ Move "A"
"move: moving east and north from README"   ! ⟨9‿4, "west"⟩ ≡ ⟨7‿3, "north"⟩ Move "RAALAL"
"move: moving west and north"               ! ⟨¯4‿1, "west"⟩ ≡ ⟨0‿0, "north"⟩ Move "LAAARALA"
"move: moving west and south"               ! ⟨¯3‿¯8, "south"⟩ ≡ ⟨2‿¯7, "east"⟩ Move "RRAAAAALA"
"move: moving east and north"               ! ⟨11‿5, "north"⟩ ≡ ⟨8‿4, "south"⟩ Move "LAAARRRALLLL"

•Out "All tests passed"
