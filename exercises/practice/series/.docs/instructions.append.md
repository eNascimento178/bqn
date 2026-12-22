# Instructions append

## Arguments and result

`Slices` takes the digits as a string `𝕨` and the length of a slice as `𝕩`.
It returns the list of slices, each a string.

## Errors

`Slices` must fail when the string is empty, or the length is not between 1 and the length of the string.

The tests check the message of the error: raise it with `!` and one of these messages:

- `"slice length cannot be greater than series length"`
- `"slice length cannot be zero"`
- `"slice length cannot be negative"`
- `"series cannot be empty"`
