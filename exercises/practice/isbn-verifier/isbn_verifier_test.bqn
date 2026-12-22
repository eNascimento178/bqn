⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Is_valid⟩ ← •Import "isbn_verifier.bqn"

suite ⇐ ⟨
  {
    description ⇐ "valid isbn"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_valid "3-598-21508-8"}
  }
  {
    description ⇐ "invalid isbn check digit"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "3-598-21508-9"}
  }
  {
    description ⇐ "valid isbn with a check digit of 10"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_valid "3-598-21507-X"}
  }
  {
    description ⇐ "check digit is a character other than X"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "3-598-21507-A"}
  }
  {
    description ⇐ "invalid check digit in isbn is not treated as zero"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "4-598-21507-B"}
  }
  {
    description ⇐ "invalid character in isbn is not treated as zero"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "3-598-P1581-X"}
  }
  {
    description ⇐ "X is only valid as a check digit"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "3-598-2X507-9"}
  }
  {
    description ⇐ "only one check digit is allowed"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "3-598-21508-96"}
  }
  {
    description ⇐ "X is not substituted by the value 10"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "3-598-2X507-5"}
  }
  {
    description ⇐ "valid isbn without separating dashes"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_valid "3598215088"}
  }
  {
    description ⇐ "isbn without separating dashes and X as check digit"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_valid "359821507X"}
  }
  {
    description ⇐ "isbn without check digit and dashes"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "359821507"}
  }
  {
    description ⇐ "too long isbn and no dashes"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "3598215078X"}
  }
  {
    description ⇐ "too short isbn"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "00"}
  }
  {
    description ⇐ "isbn without check digit"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "3-598-21507"}
  }
  {
    description ⇐ "check digit of X should not be used for 0"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "3-598-21515-X"}
  }
  {
    description ⇐ "empty isbn"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid ""}
  }
  {
    description ⇐ "input is 9 characters"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "134456729"}
  }
  {
    description ⇐ "invalid characters are not ignored after checking length"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "3132P34035"}
  }
  {
    description ⇐ "invalid characters are not ignored before checking length"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "3598P215088"}
  }
  {
    description ⇐ "input is too long but contains a valid isbn"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_valid "98245726788"}
  }
⟩
