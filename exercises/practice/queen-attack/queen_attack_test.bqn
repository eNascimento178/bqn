⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Create, Can_attack⟩ ← •Import "queen_attack.bqn"

suite ⇐ ⟨
  {
    description ⇐ "create: queen with a valid position"
    Test ⇐ {𝕊 ·: 2‿2 assert.ShouldEqual Create 2‿2}
  }
  {
    description ⇐ "create: queen must have positive row"
    Test ⇐ {𝕊 ·: Create assert._shouldFailWith_ "row not positive" ¯2‿2}
  }
  {
    description ⇐ "create: queen must have row on board"
    Test ⇐ {𝕊 ·: Create assert._shouldFailWith_ "row not on board" 8‿4}
  }
  {
    description ⇐ "create: queen must have positive column"
    Test ⇐ {𝕊 ·: Create assert._shouldFailWith_ "column not positive" 2‿¯2}
  }
  {
    description ⇐ "create: queen must have column on board"
    Test ⇐ {𝕊 ·: Create assert._shouldFailWith_ "column not on board" 4‿8}
  }
  {
    description ⇐ "canAttack: cannot attack"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 2‿4 Can_attack 6‿6}
  }
  {
    description ⇐ "canAttack: can attack on same row"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 2‿4 Can_attack 2‿6}
  }
  {
    description ⇐ "canAttack: can attack on same column"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 4‿5 Can_attack 2‿5}
  }
  {
    description ⇐ "canAttack: can attack on first diagonal"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 2‿2 Can_attack 0‿4}
  }
  {
    description ⇐ "canAttack: can attack on second diagonal"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 2‿2 Can_attack 3‿1}
  }
  {
    description ⇐ "canAttack: can attack on third diagonal"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 2‿2 Can_attack 1‿1}
  }
  {
    description ⇐ "canAttack: can attack on fourth diagonal"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1‿7 Can_attack 0‿6}
  }
  {
    description ⇐ "canAttack: cannot attack if falling diagonals are only the same when reflected across the longest falling diagonal"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 4‿1 Can_attack 2‿5}
  }
⟩
