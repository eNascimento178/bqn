# Instructions append

## Arguments and result

`Smallest` and `Largest` take the smallest factor as `𝕨` and the largest as `𝕩`.
They return a list of two values: the palindrome, and its pairs of factors, each pair with the smaller factor first, sorted.
For example, `1 Largest 9` is `⟨9, ⟨1‿9, 3‿3⟩⟩`.
When there is no palindrome, the result is `⟨@, ⟨⟩⟩`.

Multiplying every pair of factors from 1000 to 9999 makes a table of 81 million numbers: look for a faster way.

## Errors

Both functions must fail when `𝕨` is larger than `𝕩`.

The tests check the message of the error: raise it with `!` and the message `"min must be <= max"`.
