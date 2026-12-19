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

A test file ends with `RunTests` and a list of namespaces, one for each test. It exports nothing.
Its first line imports the framework from `unittest.bqn`. An exercise has its own copy of that file in its folder;
the samples here share one, so their path is `"../../unittest.bqn"`.

```
⟨assert, RunTests⟩ ← •Import "unittest.bqn"
⟨Distance⟩ ← •Import "hamming.bqn"

•args RunTests ⟨
  {
    description ⇐ "empty strands"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual "" Distance ""}
  }
  {
    description ⇐ "disallow first strand longer"
    Throws ⇐ {𝕊 ·: "AATG" Distance "AAA"}
  }
⟩
```

| Field | Contains |
|---|---|
| `description` | a string, shown in the report |
| `Test` | a function that makes the checks; `𝕊 ·:` delays them until the framework calls it |
| `Throws` | instead of `Test`: a function that has to give an error, such as `{𝕊 ·: Square ¯1}` |
| `ignore` | optional: `1` skips the test; change it to `0` to run it |

The checks are in `assert`. In the first group, the expected value is on the left:

| Check | Passes if |
|---|---|
| `expected assert.ShouldEqual F x` | they match exactly (`≡`) |
| `expected assert.ShouldBe F x` | they match, or differ only by rounding, or by an enclosed value, such as `<5` for `5` |
| `other assert.ShouldNotEqual F x` | they do not match |
| `expected tolerance assert._shouldEqualWithin F x` | the numbers differ by `tolerance` at most: `3.14 0.01 assert._shouldEqualWithin F x` |
| `assert.ShouldBeTrue F x`, `ShouldBeFalse` | the result is `1`, `0` |
| `assert.ShouldBeEmpty F x`, `ShouldNotBeEmpty` | the result has no elements, has some |
| `{𝕊 ·: F x} assert._shouldError @` | `F x` gives an error; for a test that also has other checks |

The others read as a sentence, so the result is on the left, in parentheses:

| Check | Passes if |
|---|---|
| `(F x) assert.ShouldContain 3`, `ShouldNotContain` | `3` is an element, is not an element |
| `(F x) assert.ShouldHaveLength 3` | the length is `3` |
| `(F x) assert.ShouldBeGreaterThan 3`, `ShouldBeLessThan` | the result is more, less than `3` |
| `(F x) assert.ShouldBeAtLeast 3`, `ShouldBeAtMost` | the same, but `3` passes too |

When `ShouldEqual` or `ShouldBe` fails because of the form of the result, and not its values, the report has a hint. The test still fails:

```
a column, not a list ... Fail
  expected 1‿2‿3, got (3‿1⥊1‿2‿3)
  same values, but the shape is 3‿1, not ⟨3⟩
```

The other hints are `same value, but one of them is enclosed`, `same values, but nested differently`, and `equal, except for rounding`;
`ShouldBe` accepts the first and the last of these. Two different whole numbers never pass, however close they are.

For any other comparison, give the function to `_should` or `_shouldNot`. It has to give `1` or `0`:

| Check | Passes if | Message |
|---|---|---|
| `3 <assert._should F x` | `3 < F x` | `expected 3 < 2` |
| `'a' ∊assert._shouldNot F x` | `'a'` is not an element of `F x` | `did not expect …` |
| `{𝕩>3} assert._should F x` | the function gives `1` on the result | `expected (function block) 2` |

`≡assert._should` checks the same as `assert.ShouldEqual`, but the named checks have clearer messages.

The names come from F#'s [FsUnit](https://fsprojects.github.io/FsUnit/). An error outside `Throws` and `_shouldError` is never expected: the test gets the status `error`.

Write the values directly in `Test` or `Throws`. When they are too long for that, name them first: a namespace can have any other names.
Use `args` for the arguments, and `expected` for a long expected value:

```
  {
    description ⇐ "long different strands"
    args ⇐ {strand1 ⇐ "GGACGGATTCTG", strand2 ⇐ "AGGACGGATTCT"}
    Test ⇐ {𝕊 ·: 9 assert.ShouldEqual args.strand1 Distance args.strand2}
  }
```

Call the solution only inside `Test` or `Throws`. The rest of the namespace runs while the file loads, so an error there stops the whole file.

`bqn hamming_test.bqn` runs the tests of the file, and `bqn hamming_test.bqn --all` the ignored ones too.
`RunTests` needs `•args` to see `--all`, and to know when `run.bqn` is asking for the list of tests.

## Results

| Status | Means |
|---|---|
| `pass` | every check passed |
| `fail` | a check did not pass |
| `error` | the test gave an unexpected error, or the file could not be loaded |
| `ignored` | the test was skipped |

`RunFile` returns a list of `description‿outcome`. An outcome is a list that starts with its status, and there are only five:

| Outcome | Status |
|---|---|
| `⟨"pass"⟩` | `pass` |
| `"fail"‿expected‿got` | `fail`: a `ShouldEqual` did not match |
| `"fail"‿message` | `fail`: another check failed |
| `"error"‿message` | `error` |
| `⟨"ignored"⟩` | `ignored` |

To get the results without printing them, for example in the REPL:

```
⟨RunFile, RunSuite⟩ ← •Import "unittest.bqn"
0 RunFile "grains_test.bqn"      # the results of a file
0 RunSuite suite                 # the results of a list of tests: RunTest on each of them
```

The left argument is `1` to run the ignored tests too.

`Report` and `Ok` give an error on anything else, such as an unknown status or a missing field.

## Files

| File | Role |
|---|---|
| `unittest.bqn` | the framework: `assert` and `RunTests` for the test files, the rest for `run.bqn` |
| `run.bqn` | runs many test files at once |
| `unittest_test.bqn` | tests of the framework |
| `tests/` | sample exercises: `leap`, `hamming`, `grains`, `two-fer`, each with a solution |
| `demo/` | one test for each outcome |

## Limits

- Because other names are allowed, a misspelled flag, such as `ignroe ⇐ 1`, is not noticed.
- A plain `!` inside `Test` works, but counts as `error`, because it looks the same as an error in the solution.
- An infinite loop or a crash of the interpreter stops the whole run.
