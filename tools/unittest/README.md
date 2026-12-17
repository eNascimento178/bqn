# BQN unit test framework (draft)

A small framework inspired by J's [general/unittest](https://github.com/jsoftware/general_unittest), which the J track uses.
It is an experiment: the exercises of the track do not use it, they use plain `!` lines.

## Usage

```
bqn tools/unittest/run.bqn tools/unittest/tests/*/*_test.bqn   # the sample exercises
bqn tools/unittest/run.bqn tools/unittest/demo/demo_test.bqn   # every possible outcome; fails on purpose
bqn tools/unittest/run.bqn --all file...                       # runs the ignored tests too
bqn tools/unittest/unittest_test.bqn                           # tests of the framework
```

Every test runs, even after a failure. The exit code is 1 if a test fails.

```
a test that passes ......... OK
a wrong value .............. Fail
  expected 3, got 2
an error in the solution ... Error
  not an even number
```

## A test file

A test file ends with a list of namespaces, one for each test. It exports nothing and does not import the framework.

```
⟨Distance⟩ ← •Import "hamming.bqn"

⟨
  {
    description ⇐ "empty strands"
    Test ⇐ {𝕊 t: 0 t.Equal "" Distance ""}
  }
  {
    description ⇐ "disallow first strand longer"
    error ⇐ 1
    Test ⇐ {𝕊 t: "AATG" Distance "AAA"}
  }
⟩
```

| Field | Contains |
|---|---|
| `description` | a string, shown in the report |
| `Test` | a function that makes the check; its argument `t` has the functions below |
| `ignore` | optional: `1` skips the test; change it to `0` to run it |
| `error` | optional: `1` if the test has to give an error |

| In `Test` | Does |
|---|---|
| `expected t.Equal call` | fails with `expected …, got …` if the two do not match |

Write the values directly in `Test`. When they are too long for that, name them first: a namespace can have any other names.
Use `args` for the arguments, and `expected` for a long expected value:

```
  {
    description ⇐ "long different strands"
    args ⇐ {strand1 ⇐ "GGACGGATTCTG", strand2 ⇐ "AGGACGGATTCT"}
    Test ⇐ {𝕊 t: 9 t.Equal args.strand1 Distance args.strand2}
  }
```

Call the solution only inside `Test`. The rest of the namespace runs while the file loads, so an error there stops the whole file.

## Results

| Status | Means |
|---|---|
| `pass` | the test passed, or gave the error that it had to give |
| `fail` | a `t.Equal` did not match, or the expected error did not happen |
| `error` | the test gave an unexpected error, or the file could not be loaded |
| `ignored` | the test was skipped |

`RunFile` returns a list of `status‿description‿message`, which is close to what a version 2 `results.json` needs.

## Files

| File | Role |
|---|---|
| `unittest.bqn` | the framework: `RunFile`, `RunSuite`, `Report`, `Ok` |
| `run.bqn` | the command line |
| `unittest_test.bqn` | tests of the framework |
| `tests/` | sample exercises: `leap`, `hamming`, `grains`, `two-fer`, each with a solution |
| `demo/` | one test for each outcome |

## Limits

- Because other names are allowed, a misspelled flag, such as `ignroe ⇐ 1`, is not noticed.
- A plain `!` inside `Test` works, but counts as `error`, because it looks the same as an error in the solution.
- `bqn leap_test.bqn` alone runs nothing. Students would need the framework next to the exercise, or installed.
- An infinite loop or a crash of the interpreter stops the whole run.
- There is no comparison with a tolerance yet, for exercises with floats.
