⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Allergic_to, List⟩ ← •Import "allergies.bqn"

suite ⇐ ⟨
  {
    description ⇐ "allergicTo: not allergic to anything"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 0 Allergic_to "eggs"}
  }
  {
    description ⇐ "allergicTo: allergic only to eggs"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1 Allergic_to "eggs"}
  }
  {
    description ⇐ "allergicTo: allergic to eggs and something else"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 3 Allergic_to "eggs"}
  }
  {
    description ⇐ "allergicTo: allergic to something, but not eggs"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 2 Allergic_to "eggs"}
  }
  {
    description ⇐ "allergicTo: allergic to everything"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 255 Allergic_to "eggs"}
  }
  {
    description ⇐ "allergicTo: not allergic to anything"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 0 Allergic_to "peanuts"}
  }
  {
    description ⇐ "allergicTo: allergic only to peanuts"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 2 Allergic_to "peanuts"}
  }
  {
    description ⇐ "allergicTo: allergic to peanuts and something else"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 7 Allergic_to "peanuts"}
  }
  {
    description ⇐ "allergicTo: allergic to something, but not peanuts"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 5 Allergic_to "peanuts"}
  }
  {
    description ⇐ "allergicTo: allergic to everything"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 255 Allergic_to "peanuts"}
  }
  {
    description ⇐ "allergicTo: not allergic to anything"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 0 Allergic_to "shellfish"}
  }
  {
    description ⇐ "allergicTo: allergic only to shellfish"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 4 Allergic_to "shellfish"}
  }
  {
    description ⇐ "allergicTo: allergic to shellfish and something else"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 14 Allergic_to "shellfish"}
  }
  {
    description ⇐ "allergicTo: allergic to something, but not shellfish"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 10 Allergic_to "shellfish"}
  }
  {
    description ⇐ "allergicTo: allergic to everything"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 255 Allergic_to "shellfish"}
  }
  {
    description ⇐ "allergicTo: not allergic to anything"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 0 Allergic_to "strawberries"}
  }
  {
    description ⇐ "allergicTo: allergic only to strawberries"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 8 Allergic_to "strawberries"}
  }
  {
    description ⇐ "allergicTo: allergic to strawberries and something else"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 28 Allergic_to "strawberries"}
  }
  {
    description ⇐ "allergicTo: allergic to something, but not strawberries"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 20 Allergic_to "strawberries"}
  }
  {
    description ⇐ "allergicTo: allergic to everything"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 255 Allergic_to "strawberries"}
  }
  {
    description ⇐ "allergicTo: not allergic to anything"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 0 Allergic_to "tomatoes"}
  }
  {
    description ⇐ "allergicTo: allergic only to tomatoes"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 16 Allergic_to "tomatoes"}
  }
  {
    description ⇐ "allergicTo: allergic to tomatoes and something else"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 56 Allergic_to "tomatoes"}
  }
  {
    description ⇐ "allergicTo: allergic to something, but not tomatoes"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 40 Allergic_to "tomatoes"}
  }
  {
    description ⇐ "allergicTo: allergic to everything"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 255 Allergic_to "tomatoes"}
  }
  {
    description ⇐ "allergicTo: not allergic to anything"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 0 Allergic_to "chocolate"}
  }
  {
    description ⇐ "allergicTo: allergic only to chocolate"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 32 Allergic_to "chocolate"}
  }
  {
    description ⇐ "allergicTo: allergic to chocolate and something else"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 112 Allergic_to "chocolate"}
  }
  {
    description ⇐ "allergicTo: allergic to something, but not chocolate"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 80 Allergic_to "chocolate"}
  }
  {
    description ⇐ "allergicTo: allergic to everything"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 255 Allergic_to "chocolate"}
  }
  {
    description ⇐ "allergicTo: not allergic to anything"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 0 Allergic_to "pollen"}
  }
  {
    description ⇐ "allergicTo: allergic only to pollen"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 64 Allergic_to "pollen"}
  }
  {
    description ⇐ "allergicTo: allergic to pollen and something else"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 224 Allergic_to "pollen"}
  }
  {
    description ⇐ "allergicTo: allergic to something, but not pollen"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 160 Allergic_to "pollen"}
  }
  {
    description ⇐ "allergicTo: allergic to everything"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 255 Allergic_to "pollen"}
  }
  {
    description ⇐ "allergicTo: not allergic to anything"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 0 Allergic_to "cats"}
  }
  {
    description ⇐ "allergicTo: allergic only to cats"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 128 Allergic_to "cats"}
  }
  {
    description ⇐ "allergicTo: allergic to cats and something else"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 192 Allergic_to "cats"}
  }
  {
    description ⇐ "allergicTo: allergic to something, but not cats"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 64 Allergic_to "cats"}
  }
  {
    description ⇐ "allergicTo: allergic to everything"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 255 Allergic_to "cats"}
  }
  {
    description ⇐ "list: no allergies"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual List 0}
  }
  {
    description ⇐ "list: just eggs"
    Test ⇐ {𝕊 ·: ⟨"eggs"⟩ assert.ShouldEqual List 1}
  }
  {
    description ⇐ "list: just peanuts"
    Test ⇐ {𝕊 ·: ⟨"peanuts"⟩ assert.ShouldEqual List 2}
  }
  {
    description ⇐ "list: just strawberries"
    Test ⇐ {𝕊 ·: ⟨"strawberries"⟩ assert.ShouldEqual List 8}
  }
  {
    description ⇐ "list: eggs and peanuts"
    Test ⇐ {𝕊 ·: ⟨"eggs", "peanuts"⟩ assert.ShouldEqual List 3}
  }
  {
    description ⇐ "list: more than eggs but not peanuts"
    Test ⇐ {𝕊 ·: ⟨"eggs", "shellfish"⟩ assert.ShouldEqual List 5}
  }
  {
    description ⇐ "list: lots of stuff"
    Test ⇐ {𝕊 ·: ⟨"strawberries", "tomatoes", "chocolate", "pollen", "cats"⟩ assert.ShouldEqual List 248}
  }
  {
    description ⇐ "list: everything"
    Test ⇐ {𝕊 ·: ⟨"eggs", "peanuts", "shellfish", "strawberries", "tomatoes", "chocolate", "pollen", "cats"⟩ assert.ShouldEqual List 255}
  }
  {
    description ⇐ "list: no allergen score parts"
    Test ⇐ {𝕊 ·: ⟨"eggs", "shellfish", "strawberries", "tomatoes", "chocolate", "pollen", "cats"⟩ assert.ShouldEqual List 509}
  }
  {
    description ⇐ "list: no allergen score parts without highest valid score"
    Test ⇐ {𝕊 ·: ⟨"eggs"⟩ assert.ShouldEqual List 257}
  }
⟩
