# TODO: state of the BQN track

Review from December 2026. The findings first came from reading the code against the [BQN spec](https://mlochbaum.github.io/BQN/spec/index.html). The track-repo ones were later checked with CBQN (in WSL); the test runner was not.

## What the `experiments-20-exercises` branch adds

Made by Claude Code on 15 December 2026, for review. Everything below was run with CBQN in WSL.

| Part | State |
|---|---|
| 20 practice exercises | every example solution passes its tests, and every stub fails them |
| 15 concepts | documents only, as in the J track: there are no concept exercises |
| Test generator | writes all the test files; `leap` comes out identical to the hand-written one |

The first commit of the branch is a copy of the uncommitted work that was on `main`: `leap`, the test format, `bin/test` and this file.
`main` itself was not changed.

### How to check it

```
./bin/test                                  # all exercises: example solutions against the tests
./bin/test luhn                             # one exercise
bqn exercises/practice/luhn/luhn_test.bqn   # the stub, as a student sees it
bqn bin/test_generator.bqn --check          # are the test files what the generator writes?
bqn tools/generator/template_test.bqn       # the template engine
```

### Exercises

All of them come from problem-specifications and follow the format described below.
Each one has a stub, an example solution, a template, the generated tests and an `instructions.append.md` with its arguments and result.

| Exercise | Difficulty | Calls | Practices | Would need first | Notes |
|---|---|---|---|---|---|
| [Difference of Squares](exercises/practice/difference-of-squares) | 1 | `Square_of_sum n`, `Sum_of_squares n`, `Difference_of_squares n` | folds | numbers, arrays | The third one is a train of the first two. |
| [RNA Transcription](exercises/practice/rna-transcription) | 1 | `To_rna dna` | searching | characters, selection | Index-of followed by select. |
| [Reverse String](exercises/practice/reverse-string) | 1 | `Reverse value` | arrays | basics, characters | The example is just `⌽`. The two grapheme-cluster cases are left out: a BQN string is a list of code points. |
| [Two-Fer](exercises/practice/two-fer) | 1 | `Two_fer name` | characters, blocks | basics, arrays | No name is `@`; the example uses a case header. |
| [Darts](exercises/practice/darts) | 2 | `x Score y` | booleans | numbers, folds |  |
| [Grains](exercises/practice/grains) | 2 | `Square n`, `Total @` | numbers, errors | folds | Error cases. The total is rounded to 2⋆64, because numbers are doubles. |
| [Hamming](exercises/practice/hamming) | 2 | `strand1 Distance strand2` | booleans, folds | characters | Error cases. No check is needed: `≠` fails on different lengths. |
| [Isogram](exercises/practice/isogram) | 2 | `Is_isogram phrase` | searching, selection | characters, folds | Monadic `∊`. |
| [Nucleotide Count](exercises/practice/nucleotide-count) | 2 | `Nucleotide_counts strand` | cells, errors | characters, mapping | Returns the four counts as a list in the order A, C, G, T, not a map. Error case. |
| [Pangram](exercises/practice/pangram) | 2 | `Is_pangram sentence` | searching | characters, folds |  |
| [Raindrops](exercises/practice/raindrops) | 2 | `Convert n` | selection | numbers, characters | Replicate with booleans, then choose between two values. |
| [Triangle](exercises/practice/triangle) | 2 | `Equilateral sides`, `Isosceles sides`, `Scalene sides` | trains | booleans, folds | Descriptions repeat between the three, so the tests show `property: description`. |
| [Armstrong Numbers](exercises/practice/armstrong-numbers) | 3 | `Is_armstrong_number n` | folds | numbers, characters | The two cases above 2⋆53 are left out. |
| [Collatz Conjecture](exercises/practice/collatz-conjecture) | 3 | `Steps n` | conditionals, errors | blocks | Recursion with a case header. Error cases. |
| [Scrabble Score](exercises/practice/scrabble-score) | 3 | `Score word` | searching, selection | characters, folds |  |
| [Luhn](exercises/practice/luhn) | 4 | `Valid value` | conditionals | characters, selection, folds |  |
| [Pascal's Triangle](exercises/practice/pascals-triangle) | 4 | `Rows count` | trains | arrays, conditionals | Returns a list of lists. `⍟` with a list gives every step. |
| [Conway's Game of Life](exercises/practice/game-of-life) | 5 | `Tick matrix` | cells | arrays, booleans, folds | Tables in and out; windows of 3‿3 over a padded board. |
| [Run-Length Encoding](exercises/practice/run-length-encoding) | 5 | `Encode string`, `Decode string` | grouping | characters, mapping, conditionals | The consistency case tests `Decode Encode`. |
| [Spiral Matrix](exercises/practice/spiral-matrix) | 5 | `Spiral_matrix size` | folds, grouping | arrays, selection | Returns a table, and `0‿0⥊0` for size 0. |

`config.json` has the "practices" column. The "would need first" column is only here: `configlet lint` warns about prerequisites that no concept exercise teaches.

### Concepts

In the suggested order; [`SYLLABUS.md`](SYLLABUS.md) has a diagram of how they depend on each other, and the reasons.
`introduction.md` is the first part of `about.md`, as in the J track.
The output after each example was written by CBQN, not by hand.

| Concept | About |
|---|---|
| [Basics](concepts/basics/about.md) | BQN programs apply functions to values, and evaluation runs from right to left. |
| [Arrays](concepts/arrays/about.md) | Arrays hold any values, and have a shape that gives the length of each axis. |
| [Numbers](concepts/numbers/about.md) | Every BQN number is a double-precision float, and arithmetic works on whole arrays. |
| [Characters and strings](concepts/characters/about.md) | A string is a list of characters, and characters support a little arithmetic. |
| [Folds and scans](concepts/folds/about.md) | Fold combines all the elements into one value, and scan keeps every step. |
| [Booleans](concepts/booleans/about.md) | Comparisons give 1 and 0, which are ordinary numbers that can be counted and added. |
| [Blocks](concepts/blocks/about.md) | A block between braces is a function when it mentions an argument, and a header can name its arguments. |
| [Mapping](concepts/mapping/about.md) | Modifiers such as each and table apply a function to the elements of an array. |
| [Selection](concepts/selection/about.md) | Pick, select and replicate take elements from an array by index or by condition. |
| [Conditionals](concepts/conditionals/about.md) | Predicates, choose and repeat select what to do without an if statement. |
| [Searching](concepts/searching/about.md) | Member, index-of and classify find values in an array. |
| [Errors](concepts/errors/about.md) | Assert stops the program with a message, and catch handles the failure. |
| [Trains](concepts/trains/about.md) | Functions written side by side form a new function, without naming the arguments. |
| [Grouping](concepts/grouping/about.md) | Group and grade collect and order elements by a key. |
| [Cells and windows](concepts/cells/about.md) | Rank applies a function to the rows of a table, and windows give every part of a certain length. |

### Test generator

`bin/test_generator.bqn`, described in [`tools/generator/README.md`](tools/generator/README.md).
It follows the J generator: a template per exercise in `.meta/template.bqn.tmpl`, with plain BQN inside the tags, filtered by `tests.toml`.

Differences from the J generator:

- `for`, `if`, `else` and `end` are tags of the template language, because BQN has no such statements.
- It can write all exercises at once, and `--check` can be used in CI.
- Error cases become `0∘F⎊1` lines, as described under "Test files".
- The JSON parser is a copy of bqn-libs' `json.bqn`.

### To decide

- [ ] Names that follow the property literally are sometimes poor (`Convert`, `Valid`, `Score`). Keep the rule, or choose better names?
- [ ] `nucleotide-count` returns four numbers instead of the `key‿value` pairs of the mapping table below.
- [ ] Long boards make long lines in `game-of-life`. The "one test per line" rule is kept for the test runner.
- [x] `authors`: `eNascimento178` stays in the concepts, because this branch won't be merged into the final track.
- [ ] Concept exercises: none were written. They are needed before the concepts can unlock anything.

## Where things stand

- **Track repo:** the setup is from Sept 2022, and the last real change was in Jan 2023 (razetime). Since then only bots and Exercism staff have committed.
- **Exercises:** `hello-world` (fixed), `leap` and the 20 listed above, all in the format below.
- **Test runner** ([exercism/bqn-test-runner](https://github.com/exercism/bqn-test-runner)): still the template, apart from a Dockerfile. In Sept 2026 Exercism turned off its automated dependency updates because the repo is inactive.
- **Contributions are paused** (`pause-community-contributions.yml`). Talk to Exercism on the forum before starting work.

## Track repo

- [x] **Fix the example solution.** [`.meta/example.bqn`](exercises/practice/hello-world/.meta/example.bqn) assigned a string to the function name `Hello_world`, so CBQN stopped at its first line with "Role of the two sides in assignment must match". It was never updated when the stub became a function. Now `Hello_world ⇐ {𝕊: "Hello, World!"}`.
- [x] **Delete `unit.bqn`.** Nothing uses it, the tests use plain `!` lines instead (see below), and it doesn't parse (CBQN: "Double subjects"):
  - In `_assert_eq_`, `"Got: "(•Repr fr)∾…` puts two subjects side by side.
  - In `_must_fail`, `{•Show "Test passed", p↩1}` is an immediate block. It runs while the operands are evaluated, before `𝔽` is called, so it always prints "Test passed" and sets `p` to 1.
  - The header `w 𝔽 _𝕣 x:` only accepts calls with a left argument, and `𝔽⎊… 𝕩` drops `w` anyway.
  - `{¬p? …}` has no fallback body. Since `p` is always 1, it errors on every call ("No header matched arguments").
- [x] **Make the file names agree.** `config.json` now uses `%{snake_slug}.bqn` and `%{snake_slug}_test.bqn`, matching `hello_world.bqn`.
- [x] **Write [`bin/test`](bin/test).** It had only TODO loops. It copies each example over the stub and runs the tests.
- [ ] **Fill in [`.github/workflows/test.yml`](.github/workflows/test.yml).** It still has `<image-name>` and `<track>` placeholders, and the README's test badge points to a workflow that doesn't exist.
- [ ] **`config.json` tags:** add `paradigm/array` and `platform/linux`, `platform/mac` and `platform/windows`. Fill in `key_features`.
- [ ] **Docs:** write ABOUT, INSTALLATION and TESTS, and `exercises/shared/.docs/help.md` and `tests.md`; all are TODOs. INSTALLATION should cover typing glyphs (the `\` prefix keymap and editor plugins). Check how Exercism's online editor handles BQN glyph input.
- [ ] **Exercises:** Exercism expects 20+ practice exercises besides `hello-world`. `leap` and 20 more are done.

## Exercise and test format

`hello-world` and `leap` follow this. Run the tests from anywhere with `bqn leap_test.bqn`: `•Import` resolves paths from the test file's own folder.

### Exercise files

```
exercises/practice/<slug>/
  <snake_slug>.bqn              stub
  <snake_slug>_test.bqn
  .docs/instructions.md         from problem-specifications (configlet sync)
  .docs/instructions.append.md  BQN-specific: arguments, result, argument order
  .meta/example.bqn             same exports as the stub
  .meta/config.json
  .meta/tests.toml
```

- **Stub:** export each function with `⇐` and a header that names the arguments. The body fails with a clear message:
  `Distance ⇐ {strand1 𝕊 strand2: "Please implement Distance" ! 0}`
- **Names:** the canonical `property`, capitalized: `leapYear` becomes `Leap_year`. BQN ignores case and underscores in names, and the test's `⟨Leap_year⟩ ← •Import …` sets the role, so students can't fail on spelling.

### Mapping canonical-data to BQN

| canonical | BQN |
|---|---|
| one input | `𝕩` |
| two inputs that read naturally as infix | `𝕨` and `𝕩` |
| three or more inputs, or no natural order | a list in `𝕩`, unpacked in the header (`𝕊 a‿b‿c:`), with the order written in `instructions.append.md` |
| strings | always `"…"`, even for one character (`'A'` is a character atom) |
| booleans | `0` and `1` |
| `{"error": …}` | the solution raises with `!`; the test checks only that the call fails |
| unordered results | the test sorts with `∧` before comparing; maps become a list of `key‿value` pairs |
| objects or state | the function returns a namespace |

### Test files

Plain `!` lines, no helper library. Each test is one line, `"description" ! expected ≡ call`:

```bqn
⟨Distance⟩ ← •Import "hamming.bqn"

"empty strands"                 ! 0 ≡ "" Distance ""
"long different strands"        ! 9 ≡ "GGACGGATTCTG" Distance "AGGACGGATTCT"
"disallow first strand longer"  ! "AATG" 0∘Distance⎊1 "AAT"

•Out "All tests passed"
```

- **Description:** the left argument of `!`, taken from `tests.toml`. Leave out cases with `include = false`.
- **Order:** expected on the left, call on the right.
- **Error cases:** `F 0∘Fn⎊1 x` returns 1 if the call fails. It works with one or two arguments.
- **Floats:** compare with a tolerance: `"desc" ! 1e¯9 > | 2.5 - Fn x`.
- **One failure at a time:** the first failing `!` stops the run and CBQN exits with 1. That replaces skipped tests.
- **Immediate blocks:** a block with no `𝕩`, `𝕨` or `𝕊` runs at once. Any block passed to `⎊` or used as a function needs a header or `𝕩`. Put this in `exercises/shared/.docs/tests.md`.
- **The actual value isn't shown** on failure. Students can paste the call into the REPL. The runner adds it by rewriting the test file (see "Show the actual value" under the test runner).
- **One ` ≡ ` per test line, with spaces around it**, so the runner can split expected from call.

### Stopping at the first failure in other tracks

Checked in December 2026: the `leap` test and docs of about 90 tracks, and the test runners of D, Haskell and Uiua.
Only two tracks stop the run at the first failure:

| Track | On the student's machine | Online |
|---|---|---|
| [D](https://github.com/exercism/d) | Stops: plain `assert`s in one `unittest` block | Stops too; version 1, one message |
| [Haskell](https://github.com/exercism/haskell) | Stops: `configFailFast = True` in each test file | Runs every test; version 2 |

Similar, but not the same:

- **Uiua** has one assertion per line, as we do, but `uiua test` runs them all and counts the failures. Its runner is version 1.
- **Go**'s docs say that tests "will often stop at the first error", but in `leap` `t.Fatalf` only ends its own subtest.
- **Python and Raku** document it as an option for the student.
- **J, 8th, Factor, Ballerina, Haxe** and others skip all the tests but the first, and the student enables them one by one.

Not checked: tracks with a well-known framework (JUnit, pytest) were assumed to run every test, and Ada, Coq, Forth, Io and Solidity have no `leap`.

**Recommended, as in Haskell:** keep the plain `!` lines, which stop at the first failure locally, and let the runner run every test line under `⎊`. "One test per line" makes this possible without changing the test files.
Stopping is enough for version 1. Its cost is that the student can't see how many tests pass.

## Test framework

Neither existing library is usable as it stands:

| Library | State |
|---|---|
| [razetime/bqn-unit](https://github.com/razetime/bqn-unit) (Jan 2023) | A sketch that can't load. `assert←0` and `Assert←{…}` are the same name, because names ignore case and underscores. `Assert` is missing a `;` between its cases. `_describe_` never pops its stack. It has no reporting and no exit code. |
| [codereport/bqn-test](https://github.com/codereport/bqn-test) (Feb 2025) | Works for its author, but rewrites source text line by line by looking for `UnitTest`. It has no `⎊`, so one error aborts the file. It always exits with code 0, prints colour codes, and writes `_temp` into the working directory. |

- [ ] Write a small harness of about 40 lines in bqn-libs' style (bare `!`, `_fails ← {0∘𝔽⎊1}`):
  - a list of `name‿test` pairs, each run under `⎊` with `•CurrentError`;
  - print the actual value on failure (borrowed from bqn-test's "currently:");
  - a way to skip a test, and a check that a call fails;
  - `•Exit 1` if any test fails.

## Test runner (exercism/bqn-test-runner)

- [ ] **Fix the Dockerfile:**
  - Pin a CBQN tag (the latest is v0.12.0, from June 2026) instead of building HEAD.
  - CBQN's default `make` now needs libffi and a C++ compiler (for REPLXX), and fetches Singeli and replxx with git. Either install those or build with `make FFI=0 REPLXX=0`.
  - Add `jq`, `COPY . .` and the `ENTRYPOINT`.
- [ ] **Write `bin/run.sh`.** It still runs `false`.
- [ ] **Write the runner itself in BQN**, preferably; `bin/run.sh` only calls it. CBQN has what it needs (checked with CBQN, in WSL):
  - `•FLines` reads the test file. Rewriting lines in BQN can split at the *first* ` ≡ `, which removes the sed limit below.
  - `•SH ⟨"bqn", path⟩` runs the rewritten file and returns `⟨exit code, stdout, stderr⟩`. It returns normally when the tests fail, with exit code 1 and the error in stderr.
  - Running it in a subprocess keeps a crash in the student's code (or an infinite loop, with `timeout`) out of the runner.
  - `•Import` resolves paths from the test file's own folder, so the runner doesn't need to change directory.
  - `•args` gives the runner's arguments (slug, input dir, output dir).
  - `results.json` can be written with bqn-libs `json.bqn` (see Libraries).
- [ ] **Add solutions to the golden tests.** Each `tests/*/` folder has only `expected_results.json`.
- [ ] Version 1 output (one pass or fail for the whole run) is enough to launch; Uiua does that. Per-test (version 2) results need each test line run under `⎊`, by the runner (see "Show the actual value" below) or by the harness above.
- [ ] **Show the actual value** by rewriting the test file before running it. The student's file keeps plain lines. A sed prototype was tried on leap with CBQN:
  - Put the definition in front of line 1, joined with `⋄`, so CBQN's line numbers still match the student's file:
    `Check ← {desc‿exp 𝕊 got: (desc∾": expected "∾(•Fmt exp)∾", got "∾•Fmt got) ! exp ≡ got} ⋄ `
  - Rewrite `"desc" ! exp ≡ call` to `"desc"‿(exp) Check call`. The parentheses let `exp` be any expression. Lines with no ` ≡ ` (error cases) stay as they are.
  - The description is matched as `"([^"]|"")*"`, so quotes and ` ! ` inside it are fine.
  - A failing 3rd leap test then gives `Error: year divisible by 4, not divisible by 100 in leap year: expected 1, got 0`. The error shows both `Check`'s line 1 and the test line; keep only the first line of the error plus the test line.
  - sed has no non-greedy match, so the prototype splits at the *last* ` ≡ `. The BQN runner (above) splits at the first one.
  - The run still stops at the first failure, which is enough for version 1. For version 2, `Check` can catch the failure with `⎊`, record name, status and message, and go on.
- Time isn't a concern: CBQN starts in milliseconds, well under Exercism's 20-second limit.

## Language changes since 2022

None of them break the current files.

| Change | Effect on the track |
|---|---|
| CBQN went from no releases to v0.12.0 | Pin one version in the runner and in CI |
| `•math` constants removed (Nov 2022, breaking) | Avoid them in exercises |
| `•_while_`, `•HashMap`, `•ns`, `•platform` added (2023) | Useful in exercises |
| Predicate bodies can take one or two arguments (2025) | Matters for test helpers that use `?` |

## Libraries and references

- **JSON:** [bqn-libs `json.bqn`](https://github.com/mlochbaum/bqn-libs/blob/master/json.bqn) (ISC licence, maintained) works for a test generator reading `canonical-data.json` and for writing `results.json`. How it represents values:
  - an object is `keys≍values`;
  - `true`, `false` and `null` become `<"true"`, `<"false"` and `<"null"`;
  - all-number arrays become flat numeric lists;
  - an empty list exports as `""` if its fill is a space, otherwise as `[]`.
- **Highlighting:** `highlightjs-bqn` 0.0.1 is already in Exercism's website, so `"bqn"` works. A maintained `@exercism/highlightjs-bqn` could replace it.
- **Model track:** [exercism/uiua](https://github.com/exercism/uiua) and [uiua-test-runner](https://github.com/exercism/uiua-test-runner): 101 exercises, a pinned version and a version 1 runner.
- **hello-world:** still matches problem-specifications.
