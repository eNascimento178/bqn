# Instructions append

## Arguments and result

`Square` takes the number of a square, `𝕩`, and returns its grains.
`Total` ignores its argument; the test calls it with `@`.

BQN numbers are double-precision floats.
The powers of two are exact, but the total is rounded to the nearest float, 2⋆64.

## Errors

`Square` must fail when the number is not between 1 and 64.

The tests check the message of the error: raise it with `!` and the message `"square must be between 1 and 64"`.
