⟨assert⟩ ← •Import "unittest.bqn"
⟨Word_lengths, Mirror_words, Add_prefix, Join_words, Times_table⟩ ← •Import "little_sisters_vocab.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Count the letters: three words"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 3‿5‿5 assert.ShouldEqual Word_lengths "cat"‿"horse"‿"zebra"}
  }
  {
    description ⇐ "Count the letters: one word"
    task ⇐ 1
    Test ⇐ {𝕊 ·: ⟨5⟩ assert.ShouldEqual Word_lengths ⟨"mouse"⟩}
  }
  {
    description ⇐ "Write words backwards: two words"
    task ⇐ 2
    Test ⇐ {𝕊 ·: "tac"‿"esroh" assert.ShouldEqual Mirror_words "cat"‿"horse"}
  }
  {
    description ⇐ "Write words backwards: one word"
    task ⇐ 2
    Test ⇐ {𝕊 ·: ⟨"tar"⟩ assert.ShouldEqual Mirror_words ⟨"rat"⟩}
  }
  {
    description ⇐ "Add a prefix: un"
    task ⇐ 3
    Test ⇐ {𝕊 ·: "unhappy"‿"unfair" assert.ShouldEqual "un" Add_prefix "happy"‿"fair"}
  }
  {
    description ⇐ "Add a prefix: re"
    task ⇐ 3
    Test ⇐ {𝕊 ·: ⟨"redo"⟩ assert.ShouldEqual "re" Add_prefix ⟨"do"⟩}
  }
  {
    description ⇐ "Put words together: two words"
    task ⇐ 4
    Test ⇐ {𝕊 ·: "sunflower"‿"rainbow" assert.ShouldEqual "sun"‿"rain" Join_words "flower"‿"bow"}
  }
  {
    description ⇐ "Put words together: one word"
    task ⇐ 4
    Test ⇐ {𝕊 ·: ⟨"football"⟩ assert.ShouldEqual ⟨"foot"⟩ Join_words ⟨"ball"⟩}
  }
  {
    description ⇐ "Make a times table: up to 3"
    task ⇐ 5
    Test ⇐ {𝕊 ·: (3‿3 ⥊ 1‿2‿3‿2‿4‿6‿3‿6‿9) assert.ShouldEqual Times_table 3}
  }
  {
    description ⇐ "Make a times table: up to 2"
    task ⇐ 5
    Test ⇐ {𝕊 ·: (2‿2 ⥊ 1‿2‿2‿4) assert.ShouldEqual Times_table 2}
  }
⟩
