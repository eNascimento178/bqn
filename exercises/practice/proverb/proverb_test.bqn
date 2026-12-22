⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Recite⟩ ← •Import "proverb.bqn"

suite ⇐ ⟨
  {
    description ⇐ "zero pieces"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Recite ⟨⟩}
  }
  {
    description ⇐ "one piece"
    Test ⇐ {𝕊 ·: ⟨"And all for the want of a nail."⟩ assert.ShouldEqual Recite ⟨"nail"⟩}
  }
  {
    description ⇐ "two pieces"
    Test ⇐ {𝕊 ·: ⟨"For want of a nail the shoe was lost.", "And all for the want of a nail."⟩ assert.ShouldEqual Recite ⟨"nail", "shoe"⟩}
  }
  {
    description ⇐ "three pieces"
    Test ⇐ {𝕊 ·: ⟨"For want of a nail the shoe was lost.", "For want of a shoe the horse was lost.", "And all for the want of a nail."⟩ assert.ShouldEqual Recite ⟨"nail", "shoe", "horse"⟩}
  }
  {
    description ⇐ "full proverb"
    Test ⇐ {𝕊 ·: ⟨"For want of a nail the shoe was lost.", "For want of a shoe the horse was lost.", "For want of a horse the rider was lost.", "For want of a rider the message was lost.", "For want of a message the battle was lost.", "For want of a battle the kingdom was lost.", "And all for the want of a nail."⟩ assert.ShouldEqual Recite ⟨"nail", "shoe", "horse", "rider", "message", "battle", "kingdom"⟩}
  }
  {
    description ⇐ "four pieces modernized"
    Test ⇐ {𝕊 ·: ⟨"For want of a pin the gun was lost.", "For want of a gun the soldier was lost.", "For want of a soldier the battle was lost.", "And all for the want of a pin."⟩ assert.ShouldEqual Recite ⟨"pin", "gun", "soldier", "battle"⟩}
  }
⟩
