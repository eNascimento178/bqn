# Instructions append

## Arguments and result

Both functions take a list of bytes, `𝕩`, and return a list of bytes.
A byte is a number from 0 to 255: the tests write `0x2e` as `46`.

## Errors

`Decode_message` must fail when a byte has the wrong parity.

The tests check the message of the error: raise it with `!` and the message `"wrong parity"`.
