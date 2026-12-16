⟨Two_fer⟩ ← •Import "two_fer.bqn"

"no name given"      ! "One for you, one for me." ≡ Two_fer @
"a name given"       ! "One for Alice, one for me." ≡ Two_fer "Alice"
"another name given" ! "One for Bob, one for me." ≡ Two_fer "Bob"

•Out "All tests passed"
