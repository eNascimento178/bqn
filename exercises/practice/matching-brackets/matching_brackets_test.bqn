⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Is_paired⟩ ← •Import "matching_brackets.bqn"

suite ⇐ ⟨
  {
    description ⇐ "paired square brackets"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_paired "[]"}
  }
  {
    description ⇐ "empty string"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_paired ""}
  }
  {
    description ⇐ "unpaired brackets"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_paired "[["}
  }
  {
    description ⇐ "wrong ordered brackets"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_paired "}{"}
  }
  {
    description ⇐ "wrong closing bracket"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_paired "{]"}
  }
  {
    description ⇐ "paired with whitespace"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_paired "{ }"}
  }
  {
    description ⇐ "partially paired brackets"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_paired "{[])"}
  }
  {
    description ⇐ "simple nested brackets"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_paired "{[]}"}
  }
  {
    description ⇐ "several paired brackets"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_paired "{}[]"}
  }
  {
    description ⇐ "paired and nested brackets"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_paired "([{}({}[])])"}
  }
  {
    description ⇐ "unopened closing brackets"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_paired "{[)][]}"}
  }
  {
    description ⇐ "unpaired and nested brackets"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_paired "([{])"}
  }
  {
    description ⇐ "paired and wrong nested brackets"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_paired "[({]})"}
  }
  {
    description ⇐ "paired and wrong nested brackets but innermost are correct"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_paired "[({}])"}
  }
  {
    description ⇐ "paired and incomplete brackets"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_paired "{}["}
  }
  {
    description ⇐ "too many closing brackets"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_paired "[]]"}
  }
  {
    description ⇐ "early unexpected brackets"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_paired ")()"}
  }
  {
    description ⇐ "early mismatched brackets"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_paired "{)()"}
  }
  {
    description ⇐ "math expression"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_paired "(((185 + 223.85) * 15) - 543)/2"}
  }
  {
    description ⇐ "complex latex expression"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_paired "\left(\begin{array}{cc} \frac{1}{3} & x\\ \mathrm{e}^{x} &... x^2 \end{array}\right)"}
  }
⟩
