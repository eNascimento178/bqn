# The Exercism version

`unittest.bqn` is the version for the exercises: a copy of it goes in the folder of each exercise, next to the test file.
It has fewer checks than the [general version](../README.md), no options, and hints for the students.

```
bqn grains_test.bqn
```

```
⟨assert, RunTests⟩ ← •Import "unittest.bqn"
⟨Square, Total⟩ ← •Import "grains.bqn"

RunTests ⟨
  {
    description ⇐ "grains on square 1"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Square 1}
  }
  {
    description ⇐ "square 0 is invalid"
    hint ⇐ "use ! to give an error"
    Throws ⇐ {𝕊 ·: Square 0}
  }
⟩
```

| Field | Contains |
|---|---|
| `description` | a string, shown in the report |
| `Test` | a function that makes the checks; `𝕊 ·:` delays them until the framework calls it |
| `Throws` | instead of `Test`: a function that has to give an error |
| `ignore` | optional: `1` skips the test; change it to `0` to run it |
| `hint` | optional: a string that the report shows if the test does not pass |

| Check | Passes if |
|---|---|
| `expected assert.ShouldEqual F x` | they match exactly (`≡`) |
| `expected assert.ShouldBe F x` | they match, or differ only by rounding, or by an enclosed value, such as `<5` for `5` |
| `expected tolerance assert._shouldEqualWithin F x` | the numbers differ by `tolerance` at most |

## Hints

When `ShouldEqual` or `ShouldBe` fails because of the form of the result, and not its values, the report says so.
The hint of the test comes after it:

```
a column, not a list ... Fail
  expected 1‿2‿3, got (3‿1⥊1‿2‿3)
  same values, but the shape is 3‿1, not ⟨3⟩
square 0 is invalid .... Fail
  expected an error, got 0.5
  hint: use ! to give an error
```

The other automatic hints are `same value, but one of them is enclosed`, `same values, but nested differently`, and
`equal, except for rounding`. Two different whole numbers never count as rounding.

## For the tools of the track

`RunTest` gives `description‿outcome‿hint`, and `RunSuite` does it for a list of tests. They do not print.
The outcomes are the same as in the general version.

A test file only calls `RunTests`, so a test runner can put its own `unittest.bqn` in the folder of the solution,
with a `RunTests` that writes `results.json`.

## Files

| File | Role |
|---|---|
| `unittest.bqn` | the file to copy |
| `unittest_test.bqn` | its tests; it also runs `../shared_test.bqn`, with what the two versions have in common |
| `tests/` | sample exercises, each with a solution. They share one `unittest.bqn`, so their path is `"../../unittest.bqn"` |

To run all the samples:

```
for f in tools/unittest/exercism/tests/*/*_test.bqn; do bqn $f; done
```
