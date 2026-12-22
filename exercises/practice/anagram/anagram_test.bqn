⟨Find_anagrams⟩ ← •Import "anagram.bqn"

"no matches"                                                                       ! ⟨⟩ ≡ "diaper" Find_anagrams ⟨"hello", "world", "zombies", "pants"⟩
"detects two anagrams"                                                             ! ⟨"lemons", "melons"⟩ ≡ "solemn" Find_anagrams ⟨"lemons", "cherry", "melons"⟩
"does not detect anagram subsets"                                                  ! ⟨⟩ ≡ "good" Find_anagrams ⟨"dog", "goody"⟩
"detects anagram"                                                                  ! ⟨"inlets"⟩ ≡ "listen" Find_anagrams ⟨"enlists", "google", "inlets", "banana"⟩
"detects three anagrams"                                                           ! ⟨"gallery", "regally", "largely"⟩ ≡ "allergy" Find_anagrams ⟨"gallery", "ballerina", "regally", "clergy", "largely", "leading"⟩
"detects multiple anagrams with different case"                                    ! ⟨"Eons", "ONES"⟩ ≡ "nose" Find_anagrams ⟨"Eons", "ONES"⟩
"does not detect non-anagrams with identical checksum"                             ! ⟨⟩ ≡ "mass" Find_anagrams ⟨"last"⟩
"detects anagrams case-insensitively"                                              ! ⟨"Carthorse"⟩ ≡ "Orchestra" Find_anagrams ⟨"cashregister", "Carthorse", "radishes"⟩
"detects anagrams using case-insensitive subject"                                  ! ⟨"carthorse"⟩ ≡ "Orchestra" Find_anagrams ⟨"cashregister", "carthorse", "radishes"⟩
"detects anagrams using case-insensitive possible matches"                         ! ⟨"Carthorse"⟩ ≡ "orchestra" Find_anagrams ⟨"cashregister", "Carthorse", "radishes"⟩
"does not detect an anagram if the original word is repeated"                      ! ⟨⟩ ≡ "go" Find_anagrams ⟨"goGoGO"⟩
"anagrams must use all letters exactly once"                                       ! ⟨⟩ ≡ "tapper" Find_anagrams ⟨"patter"⟩
"words are not anagrams of themselves"                                             ! ⟨⟩ ≡ "BANANA" Find_anagrams ⟨"BANANA"⟩
"words are not anagrams of themselves even if letter case is partially different"  ! ⟨⟩ ≡ "BANANA" Find_anagrams ⟨"Banana"⟩
"words are not anagrams of themselves even if letter case is completely different" ! ⟨⟩ ≡ "BANANA" Find_anagrams ⟨"banana"⟩
"words other than themselves can be anagrams"                                      ! ⟨"Silent"⟩ ≡ "LISTEN" Find_anagrams ⟨"LISTEN", "Silent"⟩
"different characters may have the same bytes"                                     ! ⟨⟩ ≡ "a⬂" Find_anagrams ⟨"€a"⟩

•Out "All tests passed"
