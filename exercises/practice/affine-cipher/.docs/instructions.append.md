# Instructions append

## Arguments and result

`Encode` and `Decode` take the key `a‿b` as `𝕨` and the phrase as `𝕩`, and return a string.

## Errors

Both must fail when `a` and 26 are not coprime.

The tests check the message of the error: raise it with `!` and the message `"a and m must be coprime."`.
