# Instructions append

## Arguments and result

`Clean` takes a phone number, `𝕩`, and returns its ten digits as a string.

## Errors

`Clean` must fail when the number is not valid.

The tests check the message of the error: raise it with `!` and one of these messages:

- `"must not be fewer than 10 digits"`
- `"11 digits must start with 1"`
- `"must not be greater than 11 digits"`
- `"letters not permitted"`
- `"punctuations not permitted"`
- `"area code cannot start with zero"`
- `"area code cannot start with one"`
- `"exchange code cannot start with zero"`
- `"exchange code cannot start with one"`
