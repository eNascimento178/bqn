⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Largest_product⟩ ← •Import "largest_series_product.bqn"

suite ⇐ ⟨
  {
    description ⇐ "finds the largest product if span equals length"
    Test ⇐ {𝕊 ·: 18 assert.ShouldEqual "29" Largest_product 2}
  }
  {
    description ⇐ "can find the largest product of 2 with numbers in order"
    Test ⇐ {𝕊 ·: 72 assert.ShouldEqual "0123456789" Largest_product 2}
  }
  {
    description ⇐ "can find the largest product of 2"
    Test ⇐ {𝕊 ·: 48 assert.ShouldEqual "576802143" Largest_product 2}
  }
  {
    description ⇐ "can find the largest product of 3 with numbers in order"
    Test ⇐ {𝕊 ·: 504 assert.ShouldEqual "0123456789" Largest_product 3}
  }
  {
    description ⇐ "can find the largest product of 3"
    Test ⇐ {𝕊 ·: 270 assert.ShouldEqual "1027839564" Largest_product 3}
  }
  {
    description ⇐ "can find the largest product of 5 with numbers in order"
    Test ⇐ {𝕊 ·: 15120 assert.ShouldEqual "0123456789" Largest_product 5}
  }
  {
    description ⇐ "can get the largest product of a big number"
    Test ⇐ {𝕊 ·: 23520 assert.ShouldEqual "73167176531330624919225119674426574742355349194934" Largest_product 6}
  }
  {
    description ⇐ "reports zero if the only digits are zero"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual "0000" Largest_product 2}
  }
  {
    description ⇐ "reports zero if all spans include zero"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual "99099" Largest_product 3}
  }
  {
    description ⇐ "rejects span longer than string length"
    Test ⇐ {𝕊 ·: "123" Largest_product assert._shouldFailWith_ "span must not exceed string length" 4}
  }
  {
    description ⇐ "reports 1 for empty string and empty product (0 span)"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual "" Largest_product 0}
  }
  {
    description ⇐ "reports 1 for nonempty string and empty product (0 span)"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual "123" Largest_product 0}
  }
  {
    description ⇐ "rejects empty string and nonzero span"
    Test ⇐ {𝕊 ·: "" Largest_product assert._shouldFailWith_ "span must not exceed string length" 1}
  }
  {
    description ⇐ "rejects invalid character in digits"
    Test ⇐ {𝕊 ·: "1234a5" Largest_product assert._shouldFailWith_ "digits input must only contain digits" 2}
  }
  {
    description ⇐ "rejects negative span"
    Test ⇐ {𝕊 ·: "12345" Largest_product assert._shouldFailWith_ "span must not be negative" ¯1}
  }
⟩
