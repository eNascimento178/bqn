⟨assert⟩ ← •Import "unittest.bqn"
⟨Exchange_money, Number_of_bills, Leftover, Price_tags⟩ ← •Import "currency_exchange.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Exchange money: rate 8"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 12.5 assert.ShouldEqual 100 Exchange_money 8}
  }
  {
    description ⇐ "Exchange money: rate 4"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 22.5 assert.ShouldEqual 90 Exchange_money 4}
  }
  {
    description ⇐ "Count the bills: bills of 20"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 6 assert.ShouldEqual 127 Number_of_bills 20}
  }
  {
    description ⇐ "Count the bills: bills of 50"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual 100 Number_of_bills 50}
  }
  {
    description ⇐ "Count the bills: not enough for a bill"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 9 Number_of_bills 10}
  }
  {
    description ⇐ "Calculate the leftover: bills of 20"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 7 assert.ShouldEqual 127 Leftover 20}
  }
  {
    description ⇐ "Calculate the leftover: nothing is left"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 100 Leftover 50}
  }
  {
    description ⇐ "Calculate the leftover: not enough for a bill"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 9 assert.ShouldEqual 9 Leftover 10}
  }
  {
    description ⇐ "Write the price tags: two decimals to round"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 6‿3‿5 assert.ShouldEqual 1.5 Price_tags 4‿2‿3}
  }
  {
    description ⇐ "Write the price tags: nothing to round"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 20‿40 assert.ShouldEqual 2 Price_tags 10‿20}
  }
⟩
