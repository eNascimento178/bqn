⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Evaluate⟩ ← •Import "forth.bqn"

suite ⇐ ⟨
  {
    description ⇐ "numbers just get pushed onto the stack"
    Test ⇐ {𝕊 ·: 1‿2‿3‿4‿5 assert.ShouldEqual Evaluate ⟨"1 2 3 4 5"⟩}
  }
  {
    description ⇐ "pushes negative numbers onto the stack"
    Test ⇐ {𝕊 ·: ¯1‿¯2‿¯3‿¯4‿¯5 assert.ShouldEqual Evaluate ⟨"-1 -2 -3 -4 -5"⟩}
  }
  {
    description ⇐ "can add two numbers"
    Test ⇐ {𝕊 ·: ⟨3⟩ assert.ShouldEqual Evaluate ⟨"1 2 +"⟩}
  }
  {
    description ⇐ "errors if there is nothing on the stack"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "empty stack" ⟨"+"⟩}
  }
  {
    description ⇐ "errors if there is only one value on the stack"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "only one value on the stack" ⟨"1 +"⟩}
  }
  {
    description ⇐ "more than two values on the stack"
    Test ⇐ {𝕊 ·: 1‿5 assert.ShouldEqual Evaluate ⟨"1 2 3 +"⟩}
  }
  {
    description ⇐ "can subtract two numbers"
    Test ⇐ {𝕊 ·: ⟨¯1⟩ assert.ShouldEqual Evaluate ⟨"3 4 -"⟩}
  }
  {
    description ⇐ "errors if there is nothing on the stack"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "empty stack" ⟨"-"⟩}
  }
  {
    description ⇐ "errors if there is only one value on the stack"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "only one value on the stack" ⟨"1 -"⟩}
  }
  {
    description ⇐ "more than two values on the stack"
    Test ⇐ {𝕊 ·: 1‿9 assert.ShouldEqual Evaluate ⟨"1 12 3 -"⟩}
  }
  {
    description ⇐ "can multiply two numbers"
    Test ⇐ {𝕊 ·: ⟨8⟩ assert.ShouldEqual Evaluate ⟨"2 4 *"⟩}
  }
  {
    description ⇐ "errors if there is nothing on the stack"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "empty stack" ⟨"*"⟩}
  }
  {
    description ⇐ "errors if there is only one value on the stack"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "only one value on the stack" ⟨"1 *"⟩}
  }
  {
    description ⇐ "more than two values on the stack"
    Test ⇐ {𝕊 ·: 1‿6 assert.ShouldEqual Evaluate ⟨"1 2 3 *"⟩}
  }
  {
    description ⇐ "can divide two numbers"
    Test ⇐ {𝕊 ·: ⟨4⟩ assert.ShouldEqual Evaluate ⟨"12 3 /"⟩}
  }
  {
    description ⇐ "performs integer division"
    Test ⇐ {𝕊 ·: ⟨2⟩ assert.ShouldEqual Evaluate ⟨"8 3 /"⟩}
  }
  {
    description ⇐ "errors if dividing by zero"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "divide by zero" ⟨"4 0 /"⟩}
  }
  {
    description ⇐ "errors if there is nothing on the stack"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "empty stack" ⟨"/"⟩}
  }
  {
    description ⇐ "errors if there is only one value on the stack"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "only one value on the stack" ⟨"1 /"⟩}
  }
  {
    description ⇐ "more than two values on the stack"
    Test ⇐ {𝕊 ·: 1‿4 assert.ShouldEqual Evaluate ⟨"1 12 3 /"⟩}
  }
  {
    description ⇐ "addition and subtraction"
    Test ⇐ {𝕊 ·: ⟨¯1⟩ assert.ShouldEqual Evaluate ⟨"1 2 + 4 -"⟩}
  }
  {
    description ⇐ "multiplication and division"
    Test ⇐ {𝕊 ·: ⟨2⟩ assert.ShouldEqual Evaluate ⟨"2 4 * 3 /"⟩}
  }
  {
    description ⇐ "multiplication and addition"
    Test ⇐ {𝕊 ·: ⟨13⟩ assert.ShouldEqual Evaluate ⟨"1 3 4 * +"⟩}
  }
  {
    description ⇐ "addition and multiplication"
    Test ⇐ {𝕊 ·: ⟨7⟩ assert.ShouldEqual Evaluate ⟨"1 3 4 + *"⟩}
  }
  {
    description ⇐ "copies a value on the stack"
    Test ⇐ {𝕊 ·: 1‿1 assert.ShouldEqual Evaluate ⟨"1 dup"⟩}
  }
  {
    description ⇐ "copies the top value on the stack"
    Test ⇐ {𝕊 ·: 1‿2‿2 assert.ShouldEqual Evaluate ⟨"1 2 dup"⟩}
  }
  {
    description ⇐ "errors if there is nothing on the stack"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "empty stack" ⟨"dup"⟩}
  }
  {
    description ⇐ "removes the top value on the stack if it is the only one"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Evaluate ⟨"1 drop"⟩}
  }
  {
    description ⇐ "removes the top value on the stack if it is not the only one"
    Test ⇐ {𝕊 ·: ⟨1⟩ assert.ShouldEqual Evaluate ⟨"1 2 drop"⟩}
  }
  {
    description ⇐ "errors if there is nothing on the stack"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "empty stack" ⟨"drop"⟩}
  }
  {
    description ⇐ "swaps the top two values on the stack if they are the only ones"
    Test ⇐ {𝕊 ·: 2‿1 assert.ShouldEqual Evaluate ⟨"1 2 swap"⟩}
  }
  {
    description ⇐ "swaps the top two values on the stack if they are not the only ones"
    Test ⇐ {𝕊 ·: 1‿3‿2 assert.ShouldEqual Evaluate ⟨"1 2 3 swap"⟩}
  }
  {
    description ⇐ "errors if there is nothing on the stack"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "empty stack" ⟨"swap"⟩}
  }
  {
    description ⇐ "errors if there is only one value on the stack"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "only one value on the stack" ⟨"1 swap"⟩}
  }
  {
    description ⇐ "copies the second element if there are only two"
    Test ⇐ {𝕊 ·: 1‿2‿1 assert.ShouldEqual Evaluate ⟨"1 2 over"⟩}
  }
  {
    description ⇐ "copies the second element if there are more than two"
    Test ⇐ {𝕊 ·: 1‿2‿3‿2 assert.ShouldEqual Evaluate ⟨"1 2 3 over"⟩}
  }
  {
    description ⇐ "errors if there is nothing on the stack"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "empty stack" ⟨"over"⟩}
  }
  {
    description ⇐ "errors if there is only one value on the stack"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "only one value on the stack" ⟨"1 over"⟩}
  }
  {
    description ⇐ "can consist of built-in words"
    Test ⇐ {𝕊 ·: 1‿1‿1 assert.ShouldEqual Evaluate ⟨": dup-twice dup dup ;", "1 dup-twice"⟩}
  }
  {
    description ⇐ "execute in the right order"
    Test ⇐ {𝕊 ·: 1‿2‿3 assert.ShouldEqual Evaluate ⟨": countup 1 2 3 ;", "countup"⟩}
  }
  {
    description ⇐ "can override other user-defined words"
    Test ⇐ {𝕊 ·: 1‿1‿1 assert.ShouldEqual Evaluate ⟨": foo dup ;", ": foo dup dup ;", "1 foo"⟩}
  }
  {
    description ⇐ "can override built-in words"
    Test ⇐ {𝕊 ·: 1‿1 assert.ShouldEqual Evaluate ⟨": swap dup ;", "1 swap"⟩}
  }
  {
    description ⇐ "can override built-in operators"
    Test ⇐ {𝕊 ·: ⟨12⟩ assert.ShouldEqual Evaluate ⟨": + * ;", "3 4 +"⟩}
  }
  {
    description ⇐ "can use different words with the same name"
    Test ⇐ {𝕊 ·: 5‿6 assert.ShouldEqual Evaluate ⟨": foo 5 ;", ": bar foo ;", ": foo 6 ;", "bar foo"⟩}
  }
  {
    description ⇐ "can define word that uses word with the same name"
    Test ⇐ {𝕊 ·: ⟨11⟩ assert.ShouldEqual Evaluate ⟨": foo 10 ;", ": foo foo 1 + ;", "foo"⟩}
  }
  {
    description ⇐ "cannot redefine non-negative numbers"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "illegal operation" ⟨": 1 2 ;"⟩}
  }
  {
    description ⇐ "cannot redefine negative numbers"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "illegal operation" ⟨": -1 2 ;"⟩}
  }
  {
    description ⇐ "errors if executing a non-existent word"
    Test ⇐ {𝕊 ·: Evaluate assert._shouldFailWith_ "undefined operation" ⟨"foo"⟩}
  }
  {
    description ⇐ "only defines locally"
    Test ⇐ {𝕊 ·: ⟨⟨0⟩, ⟨2⟩⟩ assert.ShouldEqual Evaluate¨ ⟨⟨": + - ;", "1 1 +"⟩, ⟨"1 1 +"⟩⟩}
  }
  {
    description ⇐ "DUP is case-insensitive"
    Test ⇐ {𝕊 ·: 1‿1‿1‿1 assert.ShouldEqual Evaluate ⟨"1 DUP Dup dup"⟩}
  }
  {
    description ⇐ "DROP is case-insensitive"
    Test ⇐ {𝕊 ·: ⟨1⟩ assert.ShouldEqual Evaluate ⟨"1 2 3 4 DROP Drop drop"⟩}
  }
  {
    description ⇐ "SWAP is case-insensitive"
    Test ⇐ {𝕊 ·: 2‿3‿4‿1 assert.ShouldEqual Evaluate ⟨"1 2 SWAP 3 Swap 4 swap"⟩}
  }
  {
    description ⇐ "OVER is case-insensitive"
    Test ⇐ {𝕊 ·: 1‿2‿1‿2‿1 assert.ShouldEqual Evaluate ⟨"1 2 OVER Over over"⟩}
  }
  {
    description ⇐ "user-defined words are case-insensitive"
    Test ⇐ {𝕊 ·: 1‿1‿1‿1 assert.ShouldEqual Evaluate ⟨": foo dup ;", "1 FOO Foo foo"⟩}
  }
  {
    description ⇐ "definitions are case-insensitive"
    Test ⇐ {𝕊 ·: 1‿1‿1‿1 assert.ShouldEqual Evaluate ⟨": SWAP DUP Dup dup ;", "1 swap"⟩}
  }
⟩
