# Instructions append

## Arguments and result

`Evaluate` takes the program, `𝕩`, as a list of strings, one for each line.
It returns the stack, as a list of numbers with the top of the stack last.

Words defined in one call of `Evaluate` are not known in the next one.

## Errors

`Evaluate` must fail when a word needs more values than the stack has, on a division by zero, when a word is not defined, and when a definition gives a new meaning to a number.

The tests check the message of the error: raise it with `!` and one of these messages:

- `"empty stack"`
- `"only one value on the stack"`
- `"divide by zero"`
- `"illegal operation"`
- `"undefined operation"`
