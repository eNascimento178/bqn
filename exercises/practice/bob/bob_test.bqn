⟨assert⟩ ← •Import "unittest.bqn"
⟨Response⟩ ← •Import "bob.bqn"

suite ⇐ ⟨
  {
    description ⇐ "asking a question"
    Test ⇐ {𝕊 ·: "Sure." assert.ShouldEqual Response "Does this cryogenic chamber make me look fat?"}
  }
  {
    description ⇐ "shouting"
    Test ⇐ {𝕊 ·: "Whoa, chill out!" assert.ShouldEqual Response "WATCH OUT!"}
  }
  {
    description ⇐ "forceful question"
    Test ⇐ {𝕊 ·: "Calm down, I know what I'm doing!" assert.ShouldEqual Response "WHAT'S GOING ON?"}
  }
  {
    description ⇐ "silence"
    Test ⇐ {𝕊 ·: "Fine. Be that way!" assert.ShouldEqual Response ""}
  }
  {
    description ⇐ "stating something"
    Test ⇐ {𝕊 ·: "Whatever." assert.ShouldEqual Response "Tom-ay-to, tom-aaaah-to."}
  }
  {
    description ⇐ "asking a numeric question"
    Test ⇐ {𝕊 ·: "Sure." assert.ShouldEqual Response "You are, what, like 15?"}
  }
  {
    description ⇐ "asking gibberish"
    Test ⇐ {𝕊 ·: "Sure." assert.ShouldEqual Response "fffbbcbeab?"}
  }
  {
    description ⇐ "question with no letters"
    Test ⇐ {𝕊 ·: "Sure." assert.ShouldEqual Response "4?"}
  }
  {
    description ⇐ "non-letters with question"
    Test ⇐ {𝕊 ·: "Sure." assert.ShouldEqual Response ":) ?"}
  }
  {
    description ⇐ "prattling on"
    Test ⇐ {𝕊 ·: "Sure." assert.ShouldEqual Response "Wait! Hang on. Are you going to be OK?"}
  }
  {
    description ⇐ "ending with whitespace"
    Test ⇐ {𝕊 ·: "Sure." assert.ShouldEqual Response "Okay if like my  spacebar  quite a bit?   "}
  }
  {
    description ⇐ "multiple line question"
    Test ⇐ {𝕊 ·: "Sure." assert.ShouldEqual Response ((@+⟨10⟩)∾"Does this cryogenic chamber make"∾(@+⟨10⟩)∾" me look fat?")}
  }
  {
    description ⇐ "shouting gibberish"
    Test ⇐ {𝕊 ·: "Whoa, chill out!" assert.ShouldEqual Response "FCECDFCAAB"}
  }
  {
    description ⇐ "shouting a statement containing a question mark"
    Test ⇐ {𝕊 ·: "Whoa, chill out!" assert.ShouldEqual Response "DO LIONS EAT PEOPLE? AHHHHH."}
  }
  {
    description ⇐ "shouting numbers"
    Test ⇐ {𝕊 ·: "Whoa, chill out!" assert.ShouldEqual Response "1, 2, 3 GO!"}
  }
  {
    description ⇐ "shouting with special characters"
    Test ⇐ {𝕊 ·: "Whoa, chill out!" assert.ShouldEqual Response "ZOMG THE %^*@#$(*^ ZOMBIES ARE COMING!!11!!1!"}
  }
  {
    description ⇐ "shouting with no exclamation mark"
    Test ⇐ {𝕊 ·: "Whoa, chill out!" assert.ShouldEqual Response "I HATE THE DENTIST"}
  }
  {
    description ⇐ "prolonged silence"
    Test ⇐ {𝕊 ·: "Fine. Be that way!" assert.ShouldEqual Response "          "}
  }
  {
    description ⇐ "alternate silence"
    Test ⇐ {𝕊 ·: "Fine. Be that way!" assert.ShouldEqual Response (@+9‿9‿9‿9‿9‿9‿9‿9‿9‿9)}
  }
  {
    description ⇐ "other whitespace"
    Test ⇐ {𝕊 ·: "Fine. Be that way!" assert.ShouldEqual Response ((@+10‿13)∾" "∾(@+⟨9⟩))}
  }
  {
    description ⇐ "talking forcefully"
    Test ⇐ {𝕊 ·: "Whatever." assert.ShouldEqual Response "Hi there!"}
  }
  {
    description ⇐ "using acronyms in regular speech"
    Test ⇐ {𝕊 ·: "Whatever." assert.ShouldEqual Response "It's OK if you don't want to go work for NASA."}
  }
  {
    description ⇐ "no letters"
    Test ⇐ {𝕊 ·: "Whatever." assert.ShouldEqual Response "1, 2, 3"}
  }
  {
    description ⇐ "statement containing question mark"
    Test ⇐ {𝕊 ·: "Whatever." assert.ShouldEqual Response "Ending with ? means a question."}
  }
  {
    description ⇐ "starting with whitespace"
    Test ⇐ {𝕊 ·: "Whatever." assert.ShouldEqual Response "         hmmmmmmm..."}
  }
  {
    description ⇐ "non-question ending with whitespace"
    Test ⇐ {𝕊 ·: "Whatever." assert.ShouldEqual Response "This is a statement ending with whitespace      "}
  }
⟩
