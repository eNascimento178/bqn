⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Tally⟩ ← •Import "tournament.bqn"

suite ⇐ ⟨
  {
    description ⇐ "just the header if no input"
    Test ⇐ {𝕊 ·: ⟨"Team                           | MP |  W |  D |  L |  P"⟩ assert.ShouldEqual Tally ⟨⟩}
  }
  {
    description ⇐ "a win is three points, a loss is zero points"
    Test ⇐ {𝕊 ·: ⟨"Team                           | MP |  W |  D |  L |  P", "Allegoric Alaskans             |  1 |  1 |  0 |  0 |  3", "Blithering Badgers             |  1 |  0 |  0 |  1 |  0"⟩ assert.ShouldEqual Tally ⟨"Allegoric Alaskans;Blithering Badgers;win"⟩}
  }
  {
    description ⇐ "a win can also be expressed as a loss"
    Test ⇐ {𝕊 ·: ⟨"Team                           | MP |  W |  D |  L |  P", "Allegoric Alaskans             |  1 |  1 |  0 |  0 |  3", "Blithering Badgers             |  1 |  0 |  0 |  1 |  0"⟩ assert.ShouldEqual Tally ⟨"Blithering Badgers;Allegoric Alaskans;loss"⟩}
  }
  {
    description ⇐ "a different team can win"
    Test ⇐ {𝕊 ·: ⟨"Team                           | MP |  W |  D |  L |  P", "Blithering Badgers             |  1 |  1 |  0 |  0 |  3", "Allegoric Alaskans             |  1 |  0 |  0 |  1 |  0"⟩ assert.ShouldEqual Tally ⟨"Blithering Badgers;Allegoric Alaskans;win"⟩}
  }
  {
    description ⇐ "a draw is one point each"
    Test ⇐ {𝕊 ·: ⟨"Team                           | MP |  W |  D |  L |  P", "Allegoric Alaskans             |  1 |  0 |  1 |  0 |  1", "Blithering Badgers             |  1 |  0 |  1 |  0 |  1"⟩ assert.ShouldEqual Tally ⟨"Allegoric Alaskans;Blithering Badgers;draw"⟩}
  }
  {
    description ⇐ "There can be more than one match"
    Test ⇐ {𝕊 ·: ⟨"Team                           | MP |  W |  D |  L |  P", "Allegoric Alaskans             |  2 |  2 |  0 |  0 |  6", "Blithering Badgers             |  2 |  0 |  0 |  2 |  0"⟩ assert.ShouldEqual Tally ⟨"Allegoric Alaskans;Blithering Badgers;win", "Allegoric Alaskans;Blithering Badgers;win"⟩}
  }
  {
    description ⇐ "There can be more than one winner"
    Test ⇐ {𝕊 ·: ⟨"Team                           | MP |  W |  D |  L |  P", "Allegoric Alaskans             |  2 |  1 |  0 |  1 |  3", "Blithering Badgers             |  2 |  1 |  0 |  1 |  3"⟩ assert.ShouldEqual Tally ⟨"Allegoric Alaskans;Blithering Badgers;loss", "Allegoric Alaskans;Blithering Badgers;win"⟩}
  }
  {
    description ⇐ "There can be more than two teams"
    Test ⇐ {𝕊 ·: ⟨"Team                           | MP |  W |  D |  L |  P", "Allegoric Alaskans             |  2 |  2 |  0 |  0 |  6", "Blithering Badgers             |  2 |  1 |  0 |  1 |  3", "Courageous Californians        |  2 |  0 |  0 |  2 |  0"⟩ assert.ShouldEqual Tally ⟨"Allegoric Alaskans;Blithering Badgers;win", "Blithering Badgers;Courageous Californians;win", "Courageous Californians;Allegoric Alaskans;loss"⟩}
  }
  {
    description ⇐ "typical input"
    Test ⇐ {𝕊 ·: ⟨"Team                           | MP |  W |  D |  L |  P", "Devastating Donkeys            |  3 |  2 |  1 |  0 |  7", "Allegoric Alaskans             |  3 |  2 |  0 |  1 |  6", "Blithering Badgers             |  3 |  1 |  0 |  2 |  3", "Courageous Californians        |  3 |  0 |  1 |  2 |  1"⟩ assert.ShouldEqual Tally ⟨"Allegoric Alaskans;Blithering Badgers;win", "Devastating Donkeys;Courageous Californians;draw", "Devastating Donkeys;Allegoric Alaskans;win", "Courageous Californians;Blithering Badgers;loss", "Blithering Badgers;Devastating Donkeys;loss", "Allegoric Alaskans;Courageous Californians;win"⟩}
  }
  {
    description ⇐ "incomplete competition (not all pairs have played)"
    Test ⇐ {𝕊 ·: ⟨"Team                           | MP |  W |  D |  L |  P", "Allegoric Alaskans             |  3 |  2 |  0 |  1 |  6", "Blithering Badgers             |  2 |  1 |  1 |  0 |  4", "Courageous Californians        |  2 |  0 |  1 |  1 |  1", "Devastating Donkeys            |  1 |  0 |  0 |  1 |  0"⟩ assert.ShouldEqual Tally ⟨"Allegoric Alaskans;Blithering Badgers;loss", "Devastating Donkeys;Allegoric Alaskans;loss", "Courageous Californians;Blithering Badgers;draw", "Allegoric Alaskans;Courageous Californians;win"⟩}
  }
  {
    description ⇐ "ties broken alphabetically"
    Test ⇐ {𝕊 ·: ⟨"Team                           | MP |  W |  D |  L |  P", "Allegoric Alaskans             |  3 |  2 |  1 |  0 |  7", "Courageous Californians        |  3 |  2 |  1 |  0 |  7", "Blithering Badgers             |  3 |  0 |  1 |  2 |  1", "Devastating Donkeys            |  3 |  0 |  1 |  2 |  1"⟩ assert.ShouldEqual Tally ⟨"Courageous Californians;Devastating Donkeys;win", "Allegoric Alaskans;Blithering Badgers;win", "Devastating Donkeys;Allegoric Alaskans;loss", "Courageous Californians;Blithering Badgers;win", "Blithering Badgers;Devastating Donkeys;draw", "Allegoric Alaskans;Courageous Californians;draw"⟩}
  }
  {
    description ⇐ "ensure points sorted numerically"
    Test ⇐ {𝕊 ·: ⟨"Team                           | MP |  W |  D |  L |  P", "Devastating Donkeys            |  5 |  4 |  0 |  1 | 12", "Blithering Badgers             |  5 |  1 |  0 |  4 |  3"⟩ assert.ShouldEqual Tally ⟨"Devastating Donkeys;Blithering Badgers;win", "Devastating Donkeys;Blithering Badgers;win", "Devastating Donkeys;Blithering Badgers;win", "Devastating Donkeys;Blithering Badgers;win", "Blithering Badgers;Devastating Donkeys;win"⟩}
  }
⟩
