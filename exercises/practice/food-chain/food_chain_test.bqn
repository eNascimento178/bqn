⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Recite⟩ ← •Import "food_chain.bqn"

suite ⇐ ⟨
  {
    description ⇐ "fly"
    Test ⇐ {𝕊 ·: ⟨"I know an old lady who swallowed a fly.", "I don't know why she swallowed the fly. Perhaps she'll die."⟩ assert.ShouldEqual 1 Recite 1}
  }
  {
    description ⇐ "spider"
    Test ⇐ {𝕊 ·: ⟨"I know an old lady who swallowed a spider.", "It wriggled and jiggled and tickled inside her.", "She swallowed the spider to catch the fly.", "I don't know why she swallowed the fly. Perhaps she'll die."⟩ assert.ShouldEqual 2 Recite 2}
  }
  {
    description ⇐ "bird"
    Test ⇐ {𝕊 ·: ⟨"I know an old lady who swallowed a bird.", "How absurd to swallow a bird!", "She swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.", "She swallowed the spider to catch the fly.", "I don't know why she swallowed the fly. Perhaps she'll die."⟩ assert.ShouldEqual 3 Recite 3}
  }
  {
    description ⇐ "cat"
    Test ⇐ {𝕊 ·: ⟨"I know an old lady who swallowed a cat.", "Imagine that, to swallow a cat!", "She swallowed the cat to catch the bird.", "She swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.", "She swallowed the spider to catch the fly.", "I don't know why she swallowed the fly. Perhaps she'll die."⟩ assert.ShouldEqual 4 Recite 4}
  }
  {
    description ⇐ "dog"
    Test ⇐ {𝕊 ·: ⟨"I know an old lady who swallowed a dog.", "What a hog, to swallow a dog!", "She swallowed the dog to catch the cat.", "She swallowed the cat to catch the bird.", "She swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.", "She swallowed the spider to catch the fly.", "I don't know why she swallowed the fly. Perhaps she'll die."⟩ assert.ShouldEqual 5 Recite 5}
  }
  {
    description ⇐ "goat"
    Test ⇐ {𝕊 ·: ⟨"I know an old lady who swallowed a goat.", "Just opened her throat and swallowed a goat!", "She swallowed the goat to catch the dog.", "She swallowed the dog to catch the cat.", "She swallowed the cat to catch the bird.", "She swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.", "She swallowed the spider to catch the fly.", "I don't know why she swallowed the fly. Perhaps she'll die."⟩ assert.ShouldEqual 6 Recite 6}
  }
  {
    description ⇐ "cow"
    Test ⇐ {𝕊 ·: ⟨"I know an old lady who swallowed a cow.", "I don't know how she swallowed a cow!", "She swallowed the cow to catch the goat.", "She swallowed the goat to catch the dog.", "She swallowed the dog to catch the cat.", "She swallowed the cat to catch the bird.", "She swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.", "She swallowed the spider to catch the fly.", "I don't know why she swallowed the fly. Perhaps she'll die."⟩ assert.ShouldEqual 7 Recite 7}
  }
  {
    description ⇐ "horse"
    Test ⇐ {𝕊 ·: ⟨"I know an old lady who swallowed a horse.", "She's dead, of course!"⟩ assert.ShouldEqual 8 Recite 8}
  }
  {
    description ⇐ "multiple verses"
    Test ⇐ {𝕊 ·: ⟨"I know an old lady who swallowed a fly.", "I don't know why she swallowed the fly. Perhaps she'll die.", "", "I know an old lady who swallowed a spider.", "It wriggled and jiggled and tickled inside her.", "She swallowed the spider to catch the fly.", "I don't know why she swallowed the fly. Perhaps she'll die.", "", "I know an old lady who swallowed a bird.", "How absurd to swallow a bird!", "She swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.", "She swallowed the spider to catch the fly.", "I don't know why she swallowed the fly. Perhaps she'll die."⟩ assert.ShouldEqual 1 Recite 3}
  }
  {
    description ⇐ "full song"
    Test ⇐ {𝕊 ·: ⟨"I know an old lady who swallowed a fly.", "I don't know why she swallowed the fly. Perhaps she'll die.", "", "I know an old lady who swallowed a spider.", "It wriggled and jiggled and tickled inside her.", "She swallowed the spider to catch the fly.", "I don't know why she swallowed the fly. Perhaps she'll die.", "", "I know an old lady who swallowed a bird.", "How absurd to swallow a bird!", "She swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.", "She swallowed the spider to catch the fly.", "I don't know why she swallowed the fly. Perhaps she'll die.", "", "I know an old lady who swallowed a cat.", "Imagine that, to swallow a cat!", "She swallowed the cat to catch the bird.", "She swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.", "She swallowed the spider to catch the fly.", "I don't know why she swallowed the fly. Perhaps she'll die.", "", "I know an old lady who swallowed a dog.", "What a hog, to swallow a dog!", "She swallowed the dog to catch the cat.", "She swallowed the cat to catch the bird.", "She swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.", "She swallowed the spider to catch the fly.", "I don't know why she swallowed the fly. Perhaps she'll die.", "", "I know an old lady who swallowed a goat.", "Just opened her throat and swallowed a goat!", "She swallowed the goat to catch the dog.", "She swallowed the dog to catch the cat.", "She swallowed the cat to catch the bird.", "She swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.", "She swallowed the spider to catch the fly.", "I don't know why she swallowed the fly. Perhaps she'll die.", "", "I know an old lady who swallowed a cow.", "I don't know how she swallowed a cow!", "She swallowed the cow to catch the goat.", "She swallowed the goat to catch the dog.", "She swallowed the dog to catch the cat.", "She swallowed the cat to catch the bird.", "She swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.", "She swallowed the spider to catch the fly.", "I don't know why she swallowed the fly. Perhaps she'll die.", "", "I know an old lady who swallowed a horse.", "She's dead, of course!"⟩ assert.ShouldEqual 1 Recite 8}
  }
⟩
