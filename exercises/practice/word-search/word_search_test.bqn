⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Search⟩ ← •Import "word_search.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Should accept an initial game grid and a target search word"
    Test ⇐ {𝕊 ·: ⟨⟨⟩⟩ assert.ShouldEqual ⟨"jefblpepre"⟩ Search ⟨"clojure"⟩}
  }
  {
    description ⇐ "Should locate one word written left to right"
    Test ⇐ {𝕊 ·: ⟨⟨1‿1, 1‿7⟩⟩ assert.ShouldEqual ⟨"clojurermt"⟩ Search ⟨"clojure"⟩}
  }
  {
    description ⇐ "Should locate the same word written left to right in a different position"
    Test ⇐ {𝕊 ·: ⟨⟨1‿3, 1‿9⟩⟩ assert.ShouldEqual ⟨"mtclojurer"⟩ Search ⟨"clojure"⟩}
  }
  {
    description ⇐ "Should locate a different left to right word"
    Test ⇐ {𝕊 ·: ⟨⟨1‿1, 1‿6⟩⟩ assert.ShouldEqual ⟨"coffeelplx"⟩ Search ⟨"coffee"⟩}
  }
  {
    description ⇐ "Should locate that different left to right word in a different position"
    Test ⇐ {𝕊 ·: ⟨⟨1‿2, 1‿7⟩⟩ assert.ShouldEqual ⟨"xcoffeezlp"⟩ Search ⟨"coffee"⟩}
  }
  {
    description ⇐ "Should locate a left to right word in two line grid"
    Test ⇐ {𝕊 ·: ⟨⟨2‿2, 2‿8⟩⟩ assert.ShouldEqual ⟨"jefblpepre", "tclojurerm"⟩ Search ⟨"clojure"⟩}
  }
  {
    description ⇐ "Should locate a left to right word in three line grid"
    Test ⇐ {𝕊 ·: ⟨⟨3‿1, 3‿7⟩⟩ assert.ShouldEqual ⟨"camdcimgtc", "jefblpepre", "clojurermt"⟩ Search ⟨"clojure"⟩}
  }
  {
    description ⇐ "Should locate a left to right word in ten line grid"
    Test ⇐ {𝕊 ·: ⟨⟨10‿1, 10‿7⟩⟩ assert.ShouldEqual ⟨"jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"⟩ Search ⟨"clojure"⟩}
  }
  {
    description ⇐ "Should locate that left to right word in a different position in a ten line grid"
    Test ⇐ {𝕊 ·: ⟨⟨9‿1, 9‿7⟩⟩ assert.ShouldEqual ⟨"jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "clojurermt", "jalaycalmp"⟩ Search ⟨"clojure"⟩}
  }
  {
    description ⇐ "Should locate a different left to right word in a ten line grid"
    Test ⇐ {𝕊 ·: ⟨⟨7‿1, 7‿7⟩⟩ assert.ShouldEqual ⟨"jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "fortranftw", "alxhpburyi", "clojurermt", "jalaycalmp"⟩ Search ⟨"fortran"⟩}
  }
  {
    description ⇐ "Should locate multiple words"
    Test ⇐ {𝕊 ·: ⟨⟨7‿1, 7‿7⟩, ⟨10‿1, 10‿7⟩⟩ assert.ShouldEqual ⟨"jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "fortranftw", "alxhpburyi", "jalaycalmp", "clojurermt"⟩ Search ⟨"fortran", "clojure"⟩}
  }
  {
    description ⇐ "Should locate a single word written right to left"
    Test ⇐ {𝕊 ·: ⟨⟨1‿6, 1‿1⟩⟩ assert.ShouldEqual ⟨"rixilelhrs"⟩ Search ⟨"elixir"⟩}
  }
  {
    description ⇐ "Should locate multiple words written in different horizontal directions"
    Test ⇐ {𝕊 ·: ⟨⟨5‿6, 5‿1⟩, ⟨10‿1, 10‿7⟩⟩ assert.ShouldEqual ⟨"jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"⟩ Search ⟨"elixir", "clojure"⟩}
  }
  {
    description ⇐ "Should locate words written top to bottom"
    Test ⇐ {𝕊 ·: ⟨⟨10‿1, 10‿7⟩, ⟨5‿6, 5‿1⟩, ⟨1‿10, 10‿10⟩⟩ assert.ShouldEqual ⟨"jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"⟩ Search ⟨"clojure", "elixir", "ecmascript"⟩}
  }
  {
    description ⇐ "Should locate words written bottom to top"
    Test ⇐ {𝕊 ·: ⟨⟨10‿1, 10‿7⟩, ⟨5‿6, 5‿1⟩, ⟨1‿10, 10‿10⟩, ⟨5‿9, 2‿9⟩⟩ assert.ShouldEqual ⟨"jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"⟩ Search ⟨"clojure", "elixir", "ecmascript", "rust"⟩}
  }
  {
    description ⇐ "Should locate words written top left to bottom right"
    Test ⇐ {𝕊 ·: ⟨⟨10‿1, 10‿7⟩, ⟨5‿6, 5‿1⟩, ⟨1‿10, 10‿10⟩, ⟨5‿9, 2‿9⟩, ⟨1‿1, 4‿4⟩⟩ assert.ShouldEqual ⟨"jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"⟩ Search ⟨"clojure", "elixir", "ecmascript", "rust", "java"⟩}
  }
  {
    description ⇐ "Should locate words written bottom right to top left"
    Test ⇐ {𝕊 ·: ⟨⟨10‿1, 10‿7⟩, ⟨5‿6, 5‿1⟩, ⟨1‿10, 10‿10⟩, ⟨5‿9, 2‿9⟩, ⟨1‿1, 4‿4⟩, ⟨9‿8, 7‿6⟩⟩ assert.ShouldEqual ⟨"jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"⟩ Search ⟨"clojure", "elixir", "ecmascript", "rust", "java", "lua"⟩}
  }
  {
    description ⇐ "Should locate words written bottom left to top right"
    Test ⇐ {𝕊 ·: ⟨⟨10‿1, 10‿7⟩, ⟨5‿6, 5‿1⟩, ⟨1‿10, 10‿10⟩, ⟨5‿9, 2‿9⟩, ⟨1‿1, 4‿4⟩, ⟨9‿8, 7‿6⟩, ⟨6‿3, 3‿6⟩⟩ assert.ShouldEqual ⟨"jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"⟩ Search ⟨"clojure", "elixir", "ecmascript", "rust", "java", "lua", "lisp"⟩}
  }
  {
    description ⇐ "Should locate words written top right to bottom left"
    Test ⇐ {𝕊 ·: ⟨⟨10‿1, 10‿7⟩, ⟨5‿6, 5‿1⟩, ⟨1‿10, 10‿10⟩, ⟨5‿9, 2‿9⟩, ⟨1‿1, 4‿4⟩, ⟨9‿8, 7‿6⟩, ⟨6‿3, 3‿6⟩, ⟨6‿8, 9‿5⟩⟩ assert.ShouldEqual ⟨"jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"⟩ Search ⟨"clojure", "elixir", "ecmascript", "rust", "java", "lua", "lisp", "ruby"⟩}
  }
  {
    description ⇐ "Should fail to locate a word that is not in the puzzle"
    Test ⇐ {𝕊 ·: ⟨⟨10‿1, 10‿7⟩, ⟨5‿6, 5‿1⟩, ⟨1‿10, 10‿10⟩, ⟨5‿9, 2‿9⟩, ⟨1‿1, 4‿4⟩, ⟨9‿8, 7‿6⟩, ⟨6‿3, 3‿6⟩, ⟨6‿8, 9‿5⟩, ⟨⟩⟩ assert.ShouldEqual ⟨"jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"⟩ Search ⟨"clojure", "elixir", "ecmascript", "rust", "java", "lua", "lisp", "ruby", "haskell"⟩}
  }
  {
    description ⇐ "Should fail to locate words that are not on horizontal, vertical, or diagonal lines"
    Test ⇐ {𝕊 ·: ⟨⟨⟩, ⟨⟩, ⟨⟩, ⟨⟩⟩ assert.ShouldEqual ⟨"abc", "def"⟩ Search ⟨"aef", "ced", "abf", "cbd"⟩}
  }
  {
    description ⇐ "Should not concatenate different lines to find a horizontal word"
    Test ⇐ {𝕊 ·: ⟨⟨⟩⟩ assert.ShouldEqual ⟨"abceli", "xirdfg"⟩ Search ⟨"elixir"⟩}
  }
  {
    description ⇐ "Should not wrap around horizontally to find a word"
    Test ⇐ {𝕊 ·: ⟨⟨⟩⟩ assert.ShouldEqual ⟨"silabcdefp"⟩ Search ⟨"lisp"⟩}
  }
  {
    description ⇐ "Should not wrap around vertically to find a word"
    Test ⇐ {𝕊 ·: ⟨⟨⟩⟩ assert.ShouldEqual ⟨"s", "u", "r", "a", "b", "c", "t"⟩ Search ⟨"rust"⟩}
  }
⟩
