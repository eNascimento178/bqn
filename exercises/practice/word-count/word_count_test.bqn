⟨Count_words⟩ ← •Import "word_count.bqn"

"count one word"                                     ! ⟨⟨"word", 1⟩⟩ ≡ Count_words "word"
"count one of each word"                             ! ⟨⟨"each", 1⟩, ⟨"of", 1⟩, ⟨"one", 1⟩⟩ ≡ Count_words "one of each"
"multiple occurrences of a word"                     ! ⟨⟨"blue", 1⟩, ⟨"fish", 4⟩, ⟨"one", 1⟩, ⟨"red", 1⟩, ⟨"two", 1⟩⟩ ≡ Count_words "one fish two fish red fish blue fish"
"handles cramped lists"                              ! ⟨⟨"one", 1⟩, ⟨"three", 1⟩, ⟨"two", 1⟩⟩ ≡ Count_words "one,two,three"
"handles expanded lists"                             ! ⟨⟨"one", 1⟩, ⟨"three", 1⟩, ⟨"two", 1⟩⟩ ≡ Count_words ("one,"∾(@+⟨10⟩)∾"two,"∾(@+⟨10⟩)∾"three")
"ignore punctuation"                                 ! ⟨⟨"as", 1⟩, ⟨"car", 1⟩, ⟨"carpet", 1⟩, ⟨"java", 1⟩, ⟨"javascript", 1⟩⟩ ≡ Count_words "car: carpet as java: javascript!!&@$%^&"
"include numbers"                                    ! ⟨⟨"1", 1⟩, ⟨"2", 1⟩, ⟨"testing", 2⟩⟩ ≡ Count_words "testing, 1, 2 testing"
"normalize case"                                     ! ⟨⟨"go", 3⟩, ⟨"stop", 2⟩⟩ ≡ Count_words "go Go GO Stop stop"
"with apostrophes"                                   ! ⟨⟨"cry", 1⟩, ⟨"don't", 2⟩, ⟨"first", 1⟩, ⟨"getting", 1⟩, ⟨"it", 1⟩, ⟨"laugh", 1⟩, ⟨"then", 1⟩, ⟨"you're", 1⟩⟩ ≡ Count_words "'First: don't laugh. Then: don't cry. You're getting it.'"
"with quotations"                                    ! ⟨⟨"and", 1⟩, ⟨"between", 1⟩, ⟨"can't", 1⟩, ⟨"joe", 1⟩, ⟨"large", 2⟩, ⟨"tell", 1⟩⟩ ≡ Count_words "Joe can't tell between 'large' and large."
"substrings from the beginning"                      ! ⟨⟨"a", 1⟩, ⟨"and", 1⟩, ⟨"app", 1⟩, ⟨"apple", 1⟩, ⟨"between", 1⟩, ⟨"can't", 1⟩, ⟨"joe", 1⟩, ⟨"tell", 1⟩⟩ ≡ Count_words "Joe can't tell between app, apple and a."
"multiple spaces not detected as a word"             ! ⟨⟨"multiple", 1⟩, ⟨"whitespaces", 1⟩⟩ ≡ Count_words " multiple   whitespaces"
"alternating word separators not detected as a word" ! ⟨⟨"one", 1⟩, ⟨"three", 1⟩, ⟨"two", 1⟩⟩ ≡ Count_words (","∾(@+⟨10⟩)∾",one,"∾(@+⟨10⟩)∾" ,two "∾(@+⟨10⟩)∾" 'three'")
"quotation for word with apostrophe"                 ! ⟨⟨"can", 1⟩, ⟨"can't", 2⟩⟩ ≡ Count_words "can, can't, 'can't'"

•Out "All tests passed"
