# Instructions append

## Arguments and result

BQN has no objects, so the key is passed to each function.

- `Key` ignores its argument and returns a random key: a string of at least 100 lowercase letters.
- `Encode` takes the key as `𝕨` and the plaintext as `𝕩`.
- `Decode` takes the key as `𝕨` and the ciphertext as `𝕩`.

`•rand.Range` gives random numbers: `100 •rand.Range 26` is a list of 100 numbers from 0 to 25.
