# Instructions append

## Arguments and result

BQN has no maps, so both formats are lists of pairs.

`Transform` takes the old format, `𝕩`: a list of `score‿letters` pairs, where the letters are a list of strings of one letter, such as `⟨1, ⟨"A", "E"⟩⟩`.

It returns a list of `letter‿score` pairs, such as `⟨"a", 1⟩`, sorted by letter.
