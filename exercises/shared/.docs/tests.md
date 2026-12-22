# Tests

The tests need [CBQN](https://github.com/dzaima/CBQN) and the test framework, `unittest.bqn`.

Download [`unittest.bqn`](https://raw.githubusercontent.com/eNascimento178/BQN-unittest/8c9b7603914d368082cf3d99dc18d2886058026a/unittest.bqn) once into your Exercism workspace (`exercism workspace` prints where it is), two folders above this exercise: the test file imports it as `"../../unittest.bqn"`.

Then, in this exercise's folder, run the tests with the name of the test file, for example:

```sh
bqn ../../unittest.bqn hamming_test.bqn
```

Each test prints `pass`, `fail` or `error`, with a message when it does not pass.
See [Testing on the BQN track](/docs/tracks/bqn/tests) for more.
