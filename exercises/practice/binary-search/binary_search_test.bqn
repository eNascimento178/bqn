⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Find⟩ ← •Import "binary_search.bqn"

suite ⇐ ⟨
  {
    description ⇐ "finds a value in an array with one element"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual ⟨6⟩ Find 6}
  }
  {
    description ⇐ "finds a value in the middle of an array"
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual 1‿3‿4‿6‿8‿9‿11 Find 6}
  }
  {
    description ⇐ "finds a value at the beginning of an array"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿3‿4‿6‿8‿9‿11 Find 1}
  }
  {
    description ⇐ "finds a value at the end of an array"
    Test ⇐ {𝕊 ·: 6 assert.ShouldEqual 1‿3‿4‿6‿8‿9‿11 Find 11}
  }
  {
    description ⇐ "finds a value in an array of odd length"
    Test ⇐ {𝕊 ·: 9 assert.ShouldEqual 1‿3‿5‿8‿13‿21‿34‿55‿89‿144‿233‿377‿634 Find 144}
  }
  {
    description ⇐ "finds a value in an array of even length"
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual 1‿3‿5‿8‿13‿21‿34‿55‿89‿144‿233‿377 Find 21}
  }
  {
    description ⇐ "identifies that a value is not included in the array"
    Test ⇐ {𝕊 ·: 1‿3‿4‿6‿8‿9‿11 Find assert._shouldFailWith_ "value not in array" 7}
  }
  {
    description ⇐ "a value smaller than the array's smallest value is not found"
    Test ⇐ {𝕊 ·: 1‿3‿4‿6‿8‿9‿11 Find assert._shouldFailWith_ "value not in array" 0}
  }
  {
    description ⇐ "a value larger than the array's largest value is not found"
    Test ⇐ {𝕊 ·: 1‿3‿4‿6‿8‿9‿11 Find assert._shouldFailWith_ "value not in array" 13}
  }
  {
    description ⇐ "nothing is found in an empty array"
    Test ⇐ {𝕊 ·: ⟨⟩ Find assert._shouldFailWith_ "value not in array" 1}
  }
  {
    description ⇐ "nothing is found when the left and right bounds cross"
    Test ⇐ {𝕊 ·: 1‿2 Find assert._shouldFailWith_ "value not in array" 0}
  }
⟩
