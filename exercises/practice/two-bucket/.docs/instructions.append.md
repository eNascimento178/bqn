# Instructions append

## Arguments and result

`Measure` takes a list of four values, `𝕩`: the size of bucket one, the size of bucket two, the goal, and the bucket to fill first, `"one"` or `"two"`.

It returns a list of three values: the number of actions, the bucket that holds the goal, `"one"` or `"two"`, and the amount in the other bucket.
For example, `⟨4, "one", 5⟩`.

## Errors

`Measure` must fail when the goal can't be reached.

The tests check the message of the error: raise it with `!` and the message `"impossible"`.
