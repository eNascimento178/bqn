⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Create, Move⟩ ← •Import "robot_simulator.bqn"

suite ⇐ ⟨
  {
    description ⇐ "create: at origin facing north"
    Test ⇐ {𝕊 ·: ⟨0‿0, "north"⟩ assert.ShouldEqual Create ⟨0‿0, "north"⟩}
  }
  {
    description ⇐ "create: at negative position facing south"
    Test ⇐ {𝕊 ·: ⟨¯1‿¯1, "south"⟩ assert.ShouldEqual Create ⟨¯1‿¯1, "south"⟩}
  }
  {
    description ⇐ "move: changes north to east"
    Test ⇐ {𝕊 ·: ⟨0‿0, "east"⟩ assert.ShouldEqual ⟨0‿0, "north"⟩ Move "R"}
  }
  {
    description ⇐ "move: changes east to south"
    Test ⇐ {𝕊 ·: ⟨0‿0, "south"⟩ assert.ShouldEqual ⟨0‿0, "east"⟩ Move "R"}
  }
  {
    description ⇐ "move: changes south to west"
    Test ⇐ {𝕊 ·: ⟨0‿0, "west"⟩ assert.ShouldEqual ⟨0‿0, "south"⟩ Move "R"}
  }
  {
    description ⇐ "move: changes west to north"
    Test ⇐ {𝕊 ·: ⟨0‿0, "north"⟩ assert.ShouldEqual ⟨0‿0, "west"⟩ Move "R"}
  }
  {
    description ⇐ "move: changes north to west"
    Test ⇐ {𝕊 ·: ⟨0‿0, "west"⟩ assert.ShouldEqual ⟨0‿0, "north"⟩ Move "L"}
  }
  {
    description ⇐ "move: changes west to south"
    Test ⇐ {𝕊 ·: ⟨0‿0, "south"⟩ assert.ShouldEqual ⟨0‿0, "west"⟩ Move "L"}
  }
  {
    description ⇐ "move: changes south to east"
    Test ⇐ {𝕊 ·: ⟨0‿0, "east"⟩ assert.ShouldEqual ⟨0‿0, "south"⟩ Move "L"}
  }
  {
    description ⇐ "move: changes east to north"
    Test ⇐ {𝕊 ·: ⟨0‿0, "north"⟩ assert.ShouldEqual ⟨0‿0, "east"⟩ Move "L"}
  }
  {
    description ⇐ "move: facing north increments Y"
    Test ⇐ {𝕊 ·: ⟨0‿1, "north"⟩ assert.ShouldEqual ⟨0‿0, "north"⟩ Move "A"}
  }
  {
    description ⇐ "move: facing south decrements Y"
    Test ⇐ {𝕊 ·: ⟨0‿¯1, "south"⟩ assert.ShouldEqual ⟨0‿0, "south"⟩ Move "A"}
  }
  {
    description ⇐ "move: facing east increments X"
    Test ⇐ {𝕊 ·: ⟨1‿0, "east"⟩ assert.ShouldEqual ⟨0‿0, "east"⟩ Move "A"}
  }
  {
    description ⇐ "move: facing west decrements X"
    Test ⇐ {𝕊 ·: ⟨¯1‿0, "west"⟩ assert.ShouldEqual ⟨0‿0, "west"⟩ Move "A"}
  }
  {
    description ⇐ "move: moving east and north from README"
    Test ⇐ {𝕊 ·: ⟨9‿4, "west"⟩ assert.ShouldEqual ⟨7‿3, "north"⟩ Move "RAALAL"}
  }
  {
    description ⇐ "move: moving west and north"
    Test ⇐ {𝕊 ·: ⟨¯4‿1, "west"⟩ assert.ShouldEqual ⟨0‿0, "north"⟩ Move "LAAARALA"}
  }
  {
    description ⇐ "move: moving west and south"
    Test ⇐ {𝕊 ·: ⟨¯3‿¯8, "south"⟩ assert.ShouldEqual ⟨2‿¯7, "east"⟩ Move "RRAAAAALA"}
  }
  {
    description ⇐ "move: moving east and north"
    Test ⇐ {𝕊 ·: ⟨11‿5, "north"⟩ assert.ShouldEqual ⟨8‿4, "south"⟩ Move "LAAARRRALLLL"}
  }
⟩
