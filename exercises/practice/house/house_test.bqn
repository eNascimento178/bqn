⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Recite⟩ ← •Import "house.bqn"

suite ⇐ ⟨
  {
    description ⇐ "verse one - the house that jack built"
    Test ⇐ {𝕊 ·: ⟨"This is the house that Jack built."⟩ assert.ShouldEqual 1 Recite 1}
  }
  {
    description ⇐ "verse two - the malt that lay"
    Test ⇐ {𝕊 ·: ⟨"This is the malt that lay in the house that Jack built."⟩ assert.ShouldEqual 2 Recite 2}
  }
  {
    description ⇐ "verse three - the rat that ate"
    Test ⇐ {𝕊 ·: ⟨"This is the rat that ate the malt that lay in the house that Jack built."⟩ assert.ShouldEqual 3 Recite 3}
  }
  {
    description ⇐ "verse four - the cat that killed"
    Test ⇐ {𝕊 ·: ⟨"This is the cat that killed the rat that ate the malt that lay in the house that Jack built."⟩ assert.ShouldEqual 4 Recite 4}
  }
  {
    description ⇐ "verse five - the dog that worried"
    Test ⇐ {𝕊 ·: ⟨"This is the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built."⟩ assert.ShouldEqual 5 Recite 5}
  }
  {
    description ⇐ "verse six - the cow with the crumpled horn"
    Test ⇐ {𝕊 ·: ⟨"This is the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built."⟩ assert.ShouldEqual 6 Recite 6}
  }
  {
    description ⇐ "verse seven - the maiden all forlorn"
    Test ⇐ {𝕊 ·: ⟨"This is the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built."⟩ assert.ShouldEqual 7 Recite 7}
  }
  {
    description ⇐ "verse eight - the man all tattered and torn"
    Test ⇐ {𝕊 ·: ⟨"This is the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built."⟩ assert.ShouldEqual 8 Recite 8}
  }
  {
    description ⇐ "verse nine - the priest all shaven and shorn"
    Test ⇐ {𝕊 ·: ⟨"This is the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built."⟩ assert.ShouldEqual 9 Recite 9}
  }
  {
    description ⇐ "verse 10 - the rooster that crowed in the morn"
    Test ⇐ {𝕊 ·: ⟨"This is the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built."⟩ assert.ShouldEqual 10 Recite 10}
  }
  {
    description ⇐ "verse 11 - the farmer sowing his corn"
    Test ⇐ {𝕊 ·: ⟨"This is the farmer sowing his corn that kept the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built."⟩ assert.ShouldEqual 11 Recite 11}
  }
  {
    description ⇐ "verse 12 - the horse and the hound and the horn"
    Test ⇐ {𝕊 ·: ⟨"This is the horse and the hound and the horn that belonged to the farmer sowing his corn that kept the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built."⟩ assert.ShouldEqual 12 Recite 12}
  }
  {
    description ⇐ "multiple verses"
    Test ⇐ {𝕊 ·: ⟨"This is the cat that killed the rat that ate the malt that lay in the house that Jack built.", "This is the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", "This is the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", "This is the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", "This is the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built."⟩ assert.ShouldEqual 4 Recite 8}
  }
  {
    description ⇐ "full rhyme"
    Test ⇐ {𝕊 ·: ⟨"This is the house that Jack built.", "This is the malt that lay in the house that Jack built.", "This is the rat that ate the malt that lay in the house that Jack built.", "This is the cat that killed the rat that ate the malt that lay in the house that Jack built.", "This is the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", "This is the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", "This is the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", "This is the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", "This is the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", "This is the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", "This is the farmer sowing his corn that kept the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", "This is the horse and the hound and the horn that belonged to the farmer sowing his corn that kept the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built."⟩ assert.ShouldEqual 1 Recite 12}
  }
⟩
