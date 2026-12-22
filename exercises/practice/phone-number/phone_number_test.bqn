⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Clean⟩ ← •Import "phone_number.bqn"

suite ⇐ ⟨
  {
    description ⇐ "cleans the number"
    Test ⇐ {𝕊 ·: "2234567890" assert.ShouldEqual Clean "(223) 456-7890"}
  }
  {
    description ⇐ "cleans numbers with dots"
    Test ⇐ {𝕊 ·: "2234567890" assert.ShouldEqual Clean "223.456.7890"}
  }
  {
    description ⇐ "cleans numbers with multiple spaces"
    Test ⇐ {𝕊 ·: "2234567890" assert.ShouldEqual Clean "223 456   7890   "}
  }
  {
    description ⇐ "invalid when 9 digits"
    Test ⇐ {𝕊 ·: Clean assert._shouldFailWith_ "must not be fewer than 10 digits" "123456789"}
  }
  {
    description ⇐ "invalid when 11 digits does not start with a 1"
    Test ⇐ {𝕊 ·: Clean assert._shouldFailWith_ "11 digits must start with 1" "22234567890"}
  }
  {
    description ⇐ "valid when 11 digits and starting with 1"
    Test ⇐ {𝕊 ·: "2234567890" assert.ShouldEqual Clean "12234567890"}
  }
  {
    description ⇐ "valid when 11 digits and starting with 1 even with punctuation"
    Test ⇐ {𝕊 ·: "2234567890" assert.ShouldEqual Clean "+1 (223) 456-7890"}
  }
  {
    description ⇐ "invalid when more than 11 digits"
    Test ⇐ {𝕊 ·: Clean assert._shouldFailWith_ "must not be greater than 11 digits" "321234567890"}
  }
  {
    description ⇐ "invalid with letters"
    Test ⇐ {𝕊 ·: Clean assert._shouldFailWith_ "letters not permitted" "523-abc-7890"}
  }
  {
    description ⇐ "invalid with punctuations"
    Test ⇐ {𝕊 ·: Clean assert._shouldFailWith_ "punctuations not permitted" "523-@:!-7890"}
  }
  {
    description ⇐ "invalid if area code starts with 0"
    Test ⇐ {𝕊 ·: Clean assert._shouldFailWith_ "area code cannot start with zero" "(023) 456-7890"}
  }
  {
    description ⇐ "invalid if area code starts with 1"
    Test ⇐ {𝕊 ·: Clean assert._shouldFailWith_ "area code cannot start with one" "(123) 456-7890"}
  }
  {
    description ⇐ "invalid if exchange code starts with 0"
    Test ⇐ {𝕊 ·: Clean assert._shouldFailWith_ "exchange code cannot start with zero" "(223) 056-7890"}
  }
  {
    description ⇐ "invalid if exchange code starts with 1"
    Test ⇐ {𝕊 ·: Clean assert._shouldFailWith_ "exchange code cannot start with one" "(223) 156-7890"}
  }
  {
    description ⇐ "invalid if area code starts with 0 on valid 11-digit number"
    Test ⇐ {𝕊 ·: Clean assert._shouldFailWith_ "area code cannot start with zero" "1 (023) 456-7890"}
  }
  {
    description ⇐ "invalid if area code starts with 1 on valid 11-digit number"
    Test ⇐ {𝕊 ·: Clean assert._shouldFailWith_ "area code cannot start with one" "1 (123) 456-7890"}
  }
  {
    description ⇐ "invalid if exchange code starts with 0 on valid 11-digit number"
    Test ⇐ {𝕊 ·: Clean assert._shouldFailWith_ "exchange code cannot start with zero" "1 (223) 056-7890"}
  }
  {
    description ⇐ "invalid if exchange code starts with 1 on valid 11-digit number"
    Test ⇐ {𝕊 ·: Clean assert._shouldFailWith_ "exchange code cannot start with one" "1 (223) 156-7890"}
  }
⟩
