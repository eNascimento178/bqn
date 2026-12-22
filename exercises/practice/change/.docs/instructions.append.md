# Instructions append

## Arguments and result

`Find_fewest_coins` takes the list of coins as `𝕨` and the amount as `𝕩`.
It returns the coins to give, sorted from the smallest.

## Errors

`Find_fewest_coins` must fail when the amount is negative or can't be made with the coins.

The tests check the message of the error: raise it with `!` and one of these messages:

- `"can't make target with given coins"`
- `"target can't be negative"`
