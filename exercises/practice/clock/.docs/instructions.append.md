# Instructions append

## Arguments and result

BQN has no objects, so a clock is a list of two numbers, `hour‿minute`, and the functions return the time as a string such as `"08:00"`.

- `Create` takes the clock, `𝕩`.
- `Add` and `Subtract` take the clock as `𝕨` and a number of minutes as `𝕩`.
- `Equal` takes two clocks, and returns `1` if they show the same time, `0` otherwise.

The hours and minutes can be negative, or larger than a day or an hour.
