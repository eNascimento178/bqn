# Instructions append

## Arguments and result

`Search` takes the grid as `𝕨`, a list of strings of the same length, and the list of words to find as `𝕩`.

It returns, for each word, where it starts and ends: a list of two positions `row‿column`, both counted from 1, such as `⟨1‿1, 1‿7⟩`.
A word that is not in the grid gives `⟨⟩`.
