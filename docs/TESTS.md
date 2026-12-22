# Tests

The tests use a small test framework, `unittest.bqn`, from [BQN-unittest](https://github.com/eNascimento178/BQN-unittest/tree/exercism).
You need [CBQN](https://github.com/dzaima/CBQN) to run them: see [Installation](/docs/tracks/bqn/installation).

## Get the framework once

The test file of each exercise starts with

```bqn
⟨assert⟩ ← •Import "../../unittest.bqn"
```

so the framework has to be two folders above the exercise.
The Exercism CLI puts an exercise in `<workspace>/bqn/<exercise>`, so `unittest.bqn` goes in the workspace itself, the folder that has a folder for each track.
`exercism workspace` prints where it is.

Download [`unittest.bqn`](https://raw.githubusercontent.com/eNascimento178/BQN-unittest/8c9b7603914d368082cf3d99dc18d2886058026a/unittest.bqn) there, once for all the exercises:

```sh
cd "$(exercism workspace)"
curl -O https://raw.githubusercontent.com/eNascimento178/BQN-unittest/8c9b7603914d368082cf3d99dc18d2886058026a/unittest.bqn
```

## Run the tests

In the folder of the exercise, for example `hamming`:

```sh
bqn ../../unittest.bqn hamming_test.bqn
```

It prints one line for each test, with a message for each test that does not pass, and the totals.
With the stub, before any work:

```text
empty strands ..................... error
  Please implement Distance
...
disallow first strand longer ...... fail
  expected "strands must be of equal length", got "Please implement Distance"
...
0 pass, 4 fail, 5 error, 0 ignored
```

- `pass`: the result is the expected one.
- `fail`: the result is another one. The message shows both.
- `error`: the solution stopped with an error that the test did not expect. The message is the error.

`bqn` exits with 1 when a test fails or gives an error.

## How a test looks

A test file exports its tests as `suite ⇐ ⟨…⟩`. Each test is a namespace with a description and a `Test` function:

```bqn
  {
    description ⇐ "empty strands"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual "" Distance ""}
  }
```

The expected value is on the left of the check, and the call of your solution on the right. The checks are:

| Check | Passes when |
|---|---|
| `expected assert.ShouldEqual F x` | the result matches the expected value, with `≡` |
| `expected tolerance assert._shouldEqualWithin F x` | the result is a number, or an array of numbers, at most `tolerance` away from the expected one |
| `w F assert._shouldFailWith_ message x` | the call fails, and the message of the error is `message` |

To see what a call gives, paste it in the REPL, after importing your solution: `⟨Distance⟩ ← •Import "hamming.bqn"`.

## Errors

When the instructions of an exercise give an error message, the tests check it: raise the error with `!` and that message, as in

```bqn
"strands must be of equal length" ! 𝕨 =○≠ 𝕩
```

An error that a primitive raises has another message, so the test fails.
