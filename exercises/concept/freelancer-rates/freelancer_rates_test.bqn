⟨assert⟩ ← •Import "unittest.bqn"
⟨Daily_rate, With_discount, Monthly_rate, Price_range⟩ ← •Import "freelancer_rates.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Calculate the price of a day: 60 for an hour"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 480 assert.ShouldEqual Daily_rate 60}
  }
  {
    description ⇐ "Calculate the price of a day: 25 for an hour"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 200 assert.ShouldEqual Daily_rate 25}
  }
  {
    description ⇐ "Apply a discount: 10 percent"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 180 assert.ShouldEqual 10 With_discount 200}
  }
  {
    description ⇐ "Apply a discount: no discount"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 50 assert.ShouldEqual 0 With_discount 50}
  }
  {
    description ⇐ "Calculate the price of a month: no discount"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 1760 assert.ShouldEqual 0 Monthly_rate 10}
  }
  {
    description ⇐ "Calculate the price of a month: 10 percent"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 1584 assert.ShouldEqual 10 Monthly_rate 10}
  }
  {
    description ⇐ "Give a price range: 4 to 6 days"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 320‿480 assert.ShouldEqual 10 Price_range 4‿6}
  }
  {
    description ⇐ "Give a price range: 1 to 2 days"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 480‿960 assert.ShouldEqual 60 Price_range 1‿2}
  }
⟩
