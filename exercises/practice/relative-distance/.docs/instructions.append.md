# Instructions append

## Arguments and result

BQN has no maps, so the family tree is a list of `parent‿children` pairs, such as `⟨"Dalia", ⟨"Olga", "Yassin"⟩⟩`.

`Degree_of_separation` takes the family tree as `𝕨` and the names of two people as `𝕩`, `personA‿personB`.
It returns their degree of separation, or `@` when they are not related.
