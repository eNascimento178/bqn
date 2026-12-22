# Instructions append

## Arguments and result

`Encode` takes a list of numbers, `𝕩`, and returns the list of bytes.
`Decode` takes a list of bytes, `𝕩`, and returns the list of numbers.
Bytes are numbers from 0 to 255.

## Errors

`Decode` must fail when the last number is not complete.

The tests check the message of the error: raise it with `!` and the message `"incomplete sequence"`.
