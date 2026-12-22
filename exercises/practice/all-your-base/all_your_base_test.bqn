⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Rebase⟩ ← •Import "all_your_base.bqn"

suite ⇐ ⟨
  {
    description ⇐ "single bit one to decimal"
    Test ⇐ {𝕊 ·: ⟨1⟩ assert.ShouldEqual Rebase ⟨2, ⟨1⟩, 10⟩}
  }
  {
    description ⇐ "binary to single decimal"
    Test ⇐ {𝕊 ·: ⟨5⟩ assert.ShouldEqual Rebase ⟨2, 1‿0‿1, 10⟩}
  }
  {
    description ⇐ "single decimal to binary"
    Test ⇐ {𝕊 ·: 1‿0‿1 assert.ShouldEqual Rebase ⟨10, ⟨5⟩, 2⟩}
  }
  {
    description ⇐ "binary to multiple decimal"
    Test ⇐ {𝕊 ·: 4‿2 assert.ShouldEqual Rebase ⟨2, 1‿0‿1‿0‿1‿0, 10⟩}
  }
  {
    description ⇐ "decimal to binary"
    Test ⇐ {𝕊 ·: 1‿0‿1‿0‿1‿0 assert.ShouldEqual Rebase ⟨10, 4‿2, 2⟩}
  }
  {
    description ⇐ "trinary to hexadecimal"
    Test ⇐ {𝕊 ·: 2‿10 assert.ShouldEqual Rebase ⟨3, 1‿1‿2‿0, 16⟩}
  }
  {
    description ⇐ "hexadecimal to trinary"
    Test ⇐ {𝕊 ·: 1‿1‿2‿0 assert.ShouldEqual Rebase ⟨16, 2‿10, 3⟩}
  }
  {
    description ⇐ "15-bit integer"
    Test ⇐ {𝕊 ·: 6‿10‿45 assert.ShouldEqual Rebase ⟨97, 3‿46‿60, 73⟩}
  }
  {
    description ⇐ "empty list"
    Test ⇐ {𝕊 ·: ⟨0⟩ assert.ShouldEqual Rebase ⟨2, ⟨⟩, 10⟩}
  }
  {
    description ⇐ "single zero"
    Test ⇐ {𝕊 ·: ⟨0⟩ assert.ShouldEqual Rebase ⟨10, ⟨0⟩, 2⟩}
  }
  {
    description ⇐ "multiple zeros"
    Test ⇐ {𝕊 ·: ⟨0⟩ assert.ShouldEqual Rebase ⟨10, 0‿0‿0, 2⟩}
  }
  {
    description ⇐ "leading zeros"
    Test ⇐ {𝕊 ·: 4‿2 assert.ShouldEqual Rebase ⟨7, 0‿6‿0, 10⟩}
  }
  {
    description ⇐ "input base is one"
    Test ⇐ {𝕊 ·: Rebase assert._shouldFailWith_ "input base must be >= 2" ⟨1, ⟨0⟩, 10⟩}
  }
  {
    description ⇐ "input base is zero"
    Test ⇐ {𝕊 ·: Rebase assert._shouldFailWith_ "input base must be >= 2" ⟨0, ⟨⟩, 10⟩}
  }
  {
    description ⇐ "input base is negative"
    Test ⇐ {𝕊 ·: Rebase assert._shouldFailWith_ "input base must be >= 2" ⟨¯2, ⟨1⟩, 10⟩}
  }
  {
    description ⇐ "negative digit"
    Test ⇐ {𝕊 ·: Rebase assert._shouldFailWith_ "all digits must satisfy 0 <= d < input base" ⟨2, 1‿¯1‿1‿0‿1‿0, 10⟩}
  }
  {
    description ⇐ "invalid positive digit"
    Test ⇐ {𝕊 ·: Rebase assert._shouldFailWith_ "all digits must satisfy 0 <= d < input base" ⟨2, 1‿2‿1‿0‿1‿0, 10⟩}
  }
  {
    description ⇐ "output base is one"
    Test ⇐ {𝕊 ·: Rebase assert._shouldFailWith_ "output base must be >= 2" ⟨2, 1‿0‿1‿0‿1‿0, 1⟩}
  }
  {
    description ⇐ "output base is zero"
    Test ⇐ {𝕊 ·: Rebase assert._shouldFailWith_ "output base must be >= 2" ⟨10, ⟨7⟩, 0⟩}
  }
  {
    description ⇐ "output base is negative"
    Test ⇐ {𝕊 ·: Rebase assert._shouldFailWith_ "output base must be >= 2" ⟨2, ⟨1⟩, ¯7⟩}
  }
  {
    description ⇐ "both bases are negative"
    Test ⇐ {𝕊 ·: Rebase assert._shouldFailWith_ "input base must be >= 2" ⟨¯2, ⟨1⟩, ¯7⟩}
  }
⟩
