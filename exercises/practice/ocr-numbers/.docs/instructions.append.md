# Instructions append

## Arguments and result

`Convert` takes the rows of the input, `𝕩`, as a list of strings of the same length.
It returns the digits as a string, with `?` for a digit it can't read and `,` between two lines of numbers.

## Errors

`Convert` must fail when the number of rows is not a multiple of four, or the number of columns not a multiple of three.

The tests check the message of the error: raise it with `!` and one of these messages:

- `"Number of input lines is not a multiple of four"`
- `"Number of input columns is not a multiple of three"`
