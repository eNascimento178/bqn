⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Find_anagrams⟩ ← •Import "anagram.bqn"

suite ⇐ ⟨
  {
    description ⇐ "no matches"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual "diaper" Find_anagrams ⟨"hello", "world", "zombies", "pants"⟩}
  }
  {
    description ⇐ "detects two anagrams"
    Test ⇐ {𝕊 ·: ⟨"lemons", "melons"⟩ assert.ShouldEqual "solemn" Find_anagrams ⟨"lemons", "cherry", "melons"⟩}
  }
  {
    description ⇐ "does not detect anagram subsets"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual "good" Find_anagrams ⟨"dog", "goody"⟩}
  }
  {
    description ⇐ "detects anagram"
    Test ⇐ {𝕊 ·: ⟨"inlets"⟩ assert.ShouldEqual "listen" Find_anagrams ⟨"enlists", "google", "inlets", "banana"⟩}
  }
  {
    description ⇐ "detects three anagrams"
    Test ⇐ {𝕊 ·: ⟨"gallery", "regally", "largely"⟩ assert.ShouldEqual "allergy" Find_anagrams ⟨"gallery", "ballerina", "regally", "clergy", "largely", "leading"⟩}
  }
  {
    description ⇐ "detects multiple anagrams with different case"
    Test ⇐ {𝕊 ·: ⟨"Eons", "ONES"⟩ assert.ShouldEqual "nose" Find_anagrams ⟨"Eons", "ONES"⟩}
  }
  {
    description ⇐ "does not detect non-anagrams with identical checksum"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual "mass" Find_anagrams ⟨"last"⟩}
  }
  {
    description ⇐ "detects anagrams case-insensitively"
    Test ⇐ {𝕊 ·: ⟨"Carthorse"⟩ assert.ShouldEqual "Orchestra" Find_anagrams ⟨"cashregister", "Carthorse", "radishes"⟩}
  }
  {
    description ⇐ "detects anagrams using case-insensitive subject"
    Test ⇐ {𝕊 ·: ⟨"carthorse"⟩ assert.ShouldEqual "Orchestra" Find_anagrams ⟨"cashregister", "carthorse", "radishes"⟩}
  }
  {
    description ⇐ "detects anagrams using case-insensitive possible matches"
    Test ⇐ {𝕊 ·: ⟨"Carthorse"⟩ assert.ShouldEqual "orchestra" Find_anagrams ⟨"cashregister", "Carthorse", "radishes"⟩}
  }
  {
    description ⇐ "does not detect an anagram if the original word is repeated"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual "go" Find_anagrams ⟨"goGoGO"⟩}
  }
  {
    description ⇐ "anagrams must use all letters exactly once"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual "tapper" Find_anagrams ⟨"patter"⟩}
  }
  {
    description ⇐ "words are not anagrams of themselves"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual "BANANA" Find_anagrams ⟨"BANANA"⟩}
  }
  {
    description ⇐ "words are not anagrams of themselves even if letter case is partially different"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual "BANANA" Find_anagrams ⟨"Banana"⟩}
  }
  {
    description ⇐ "words are not anagrams of themselves even if letter case is completely different"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual "BANANA" Find_anagrams ⟨"banana"⟩}
  }
  {
    description ⇐ "words other than themselves can be anagrams"
    Test ⇐ {𝕊 ·: ⟨"Silent"⟩ assert.ShouldEqual "LISTEN" Find_anagrams ⟨"LISTEN", "Silent"⟩}
  }
  {
    description ⇐ "different characters may have the same bytes"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual "a⬂" Find_anagrams ⟨"€a"⟩}
  }
⟩
