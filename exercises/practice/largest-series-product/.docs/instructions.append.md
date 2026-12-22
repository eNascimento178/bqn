# Instructions append

## Arguments and result

`Largest_product` takes the digits as a string `𝕨` and the span as `𝕩`, and returns the largest product.

## Errors

`Largest_product` must fail when the span is negative or longer than the digits, and when the string has a character that is not a digit.

The tests check the message of the error: raise it with `!` and one of these messages:

- `"span must not exceed string length"`
- `"digits input must only contain digits"`
- `"span must not be negative"`
