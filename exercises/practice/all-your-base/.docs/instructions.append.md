# Instructions append

## Arguments and result

`Rebase` takes a list of three values, `𝕩`: the input base, the list of digits and the output base, in that order.
It returns the list of digits in the output base. Zero is `⟨0⟩`.

## Errors

`Rebase` must fail when a base is less than 2, or a digit is negative or not less than the input base.

The tests check the message of the error: raise it with `!` and one of these messages:

- `"input base must be >= 2"`
- `"all digits must satisfy 0 <= d < input base"`
- `"output base must be >= 2"`
