⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Count_words⟩ ← •Import "word_count.bqn"

suite ⇐ ⟨
  {
    description ⇐ "count one word"
    Test ⇐ {𝕊 ·: ⟨⟨"word", 1⟩⟩ assert.ShouldEqual Count_words "word"}
  }
  {
    description ⇐ "count one of each word"
    Test ⇐ {𝕊 ·: ⟨⟨"each", 1⟩, ⟨"of", 1⟩, ⟨"one", 1⟩⟩ assert.ShouldEqual Count_words "one of each"}
  }
  {
    description ⇐ "multiple occurrences of a word"
    Test ⇐ {𝕊 ·: ⟨⟨"blue", 1⟩, ⟨"fish", 4⟩, ⟨"one", 1⟩, ⟨"red", 1⟩, ⟨"two", 1⟩⟩ assert.ShouldEqual Count_words "one fish two fish red fish blue fish"}
  }
  {
    description ⇐ "handles cramped lists"
    Test ⇐ {𝕊 ·: ⟨⟨"one", 1⟩, ⟨"three", 1⟩, ⟨"two", 1⟩⟩ assert.ShouldEqual Count_words "one,two,three"}
  }
  {
    description ⇐ "handles expanded lists"
    Test ⇐ {𝕊 ·: ⟨⟨"one", 1⟩, ⟨"three", 1⟩, ⟨"two", 1⟩⟩ assert.ShouldEqual Count_words ("one,"∾(@+⟨10⟩)∾"two,"∾(@+⟨10⟩)∾"three")}
  }
  {
    description ⇐ "ignore punctuation"
    Test ⇐ {𝕊 ·: ⟨⟨"as", 1⟩, ⟨"car", 1⟩, ⟨"carpet", 1⟩, ⟨"java", 1⟩, ⟨"javascript", 1⟩⟩ assert.ShouldEqual Count_words "car: carpet as java: javascript!!&@$%^&"}
  }
  {
    description ⇐ "include numbers"
    Test ⇐ {𝕊 ·: ⟨⟨"1", 1⟩, ⟨"2", 1⟩, ⟨"testing", 2⟩⟩ assert.ShouldEqual Count_words "testing, 1, 2 testing"}
  }
  {
    description ⇐ "normalize case"
    Test ⇐ {𝕊 ·: ⟨⟨"go", 3⟩, ⟨"stop", 2⟩⟩ assert.ShouldEqual Count_words "go Go GO Stop stop"}
  }
  {
    description ⇐ "with apostrophes"
    Test ⇐ {𝕊 ·: ⟨⟨"cry", 1⟩, ⟨"don't", 2⟩, ⟨"first", 1⟩, ⟨"getting", 1⟩, ⟨"it", 1⟩, ⟨"laugh", 1⟩, ⟨"then", 1⟩, ⟨"you're", 1⟩⟩ assert.ShouldEqual Count_words "'First: don't laugh. Then: don't cry. You're getting it.'"}
  }
  {
    description ⇐ "with quotations"
    Test ⇐ {𝕊 ·: ⟨⟨"and", 1⟩, ⟨"between", 1⟩, ⟨"can't", 1⟩, ⟨"joe", 1⟩, ⟨"large", 2⟩, ⟨"tell", 1⟩⟩ assert.ShouldEqual Count_words "Joe can't tell between 'large' and large."}
  }
  {
    description ⇐ "substrings from the beginning"
    Test ⇐ {𝕊 ·: ⟨⟨"a", 1⟩, ⟨"and", 1⟩, ⟨"app", 1⟩, ⟨"apple", 1⟩, ⟨"between", 1⟩, ⟨"can't", 1⟩, ⟨"joe", 1⟩, ⟨"tell", 1⟩⟩ assert.ShouldEqual Count_words "Joe can't tell between app, apple and a."}
  }
  {
    description ⇐ "multiple spaces not detected as a word"
    Test ⇐ {𝕊 ·: ⟨⟨"multiple", 1⟩, ⟨"whitespaces", 1⟩⟩ assert.ShouldEqual Count_words " multiple   whitespaces"}
  }
  {
    description ⇐ "alternating word separators not detected as a word"
    Test ⇐ {𝕊 ·: ⟨⟨"one", 1⟩, ⟨"three", 1⟩, ⟨"two", 1⟩⟩ assert.ShouldEqual Count_words (","∾(@+⟨10⟩)∾",one,"∾(@+⟨10⟩)∾" ,two "∾(@+⟨10⟩)∾" 'three'")}
  }
  {
    description ⇐ "quotation for word with apostrophe"
    Test ⇐ {𝕊 ·: ⟨⟨"can", 1⟩, ⟨"can't", 2⟩⟩ assert.ShouldEqual Count_words "can, can't, 'can't'"}
  }
⟩
