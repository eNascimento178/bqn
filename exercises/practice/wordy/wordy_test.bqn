⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Answer⟩ ← •Import "wordy.bqn"

suite ⇐ ⟨
  {
    description ⇐ "just a number"
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual Answer "What is 5?"}
  }
  {
    description ⇐ "just a zero"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Answer "What is 0?"}
  }
  {
    description ⇐ "just a negative number"
    Test ⇐ {𝕊 ·: ¯123 assert.ShouldEqual Answer "What is -123?"}
  }
  {
    description ⇐ "addition"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Answer "What is 1 plus 1?"}
  }
  {
    description ⇐ "addition with a left hand zero"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Answer "What is 0 plus 2?"}
  }
  {
    description ⇐ "addition with a right hand zero"
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Answer "What is 3 plus 0?"}
  }
  {
    description ⇐ "more addition"
    Test ⇐ {𝕊 ·: 55 assert.ShouldEqual Answer "What is 53 plus 2?"}
  }
  {
    description ⇐ "addition with negative numbers"
    Test ⇐ {𝕊 ·: ¯11 assert.ShouldEqual Answer "What is -1 plus -10?"}
  }
  {
    description ⇐ "large addition"
    Test ⇐ {𝕊 ·: 45801 assert.ShouldEqual Answer "What is 123 plus 45678?"}
  }
  {
    description ⇐ "subtraction"
    Test ⇐ {𝕊 ·: 16 assert.ShouldEqual Answer "What is 4 minus -12?"}
  }
  {
    description ⇐ "multiplication"
    Test ⇐ {𝕊 ·: ¯75 assert.ShouldEqual Answer "What is -3 multiplied by 25?"}
  }
  {
    description ⇐ "division"
    Test ⇐ {𝕊 ·: ¯11 assert.ShouldEqual Answer "What is 33 divided by -3?"}
  }
  {
    description ⇐ "multiple additions"
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Answer "What is 1 plus 1 plus 1?"}
  }
  {
    description ⇐ "addition and subtraction"
    Test ⇐ {𝕊 ·: 8 assert.ShouldEqual Answer "What is 1 plus 5 minus -2?"}
  }
  {
    description ⇐ "multiple subtraction"
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Answer "What is 20 minus 4 minus 13?"}
  }
  {
    description ⇐ "subtraction then addition"
    Test ⇐ {𝕊 ·: 14 assert.ShouldEqual Answer "What is 17 minus 6 plus 3?"}
  }
  {
    description ⇐ "multiple multiplication"
    Test ⇐ {𝕊 ·: ¯12 assert.ShouldEqual Answer "What is 2 multiplied by -2 multiplied by 3?"}
  }
  {
    description ⇐ "addition and multiplication"
    Test ⇐ {𝕊 ·: ¯8 assert.ShouldEqual Answer "What is -3 plus 7 multiplied by -2?"}
  }
  {
    description ⇐ "multiple division"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Answer "What is -12 divided by 2 divided by -3?"}
  }
  {
    description ⇐ "unknown operation"
    Test ⇐ {𝕊 ·: Answer assert._shouldFailWith_ "unknown operation" "What is 52 cubed?"}
  }
  {
    description ⇐ "Non math question"
    Test ⇐ {𝕊 ·: Answer assert._shouldFailWith_ "unknown operation" "Who is the President of the United States?"}
  }
  {
    description ⇐ "reject problem missing an operand"
    Test ⇐ {𝕊 ·: Answer assert._shouldFailWith_ "syntax error" "What is 1 plus?"}
  }
  {
    description ⇐ "reject problem with no operands or operators"
    Test ⇐ {𝕊 ·: Answer assert._shouldFailWith_ "syntax error" "What is?"}
  }
  {
    description ⇐ "reject two operations in a row"
    Test ⇐ {𝕊 ·: Answer assert._shouldFailWith_ "syntax error" "What is 1 plus plus 2?"}
  }
  {
    description ⇐ "reject two numbers in a row"
    Test ⇐ {𝕊 ·: Answer assert._shouldFailWith_ "syntax error" "What is 1 plus 2 1?"}
  }
  {
    description ⇐ "reject postfix notation"
    Test ⇐ {𝕊 ·: Answer assert._shouldFailWith_ "syntax error" "What is 1 2 plus?"}
  }
  {
    description ⇐ "reject prefix notation"
    Test ⇐ {𝕊 ·: Answer assert._shouldFailWith_ "syntax error" "What is plus 1 2?"}
  }
⟩
