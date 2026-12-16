# TODO: state of the BQN track

Review from December 2026. The findings first came from reading the code against the [BQN spec](https://mlochbaum.github.io/BQN/spec/index.html). The track-repo ones were later checked with CBQN (in WSL); the test runner was not.

## Where things stand

- **Track repo:** the setup is from Sept 2022, and the last real change was in Jan 2023 (razetime). Since then only bots and Exercism staff have committed.
- **Exercises:** `hello-world` (fixed) and `leap`, both in the format below. Not committed yet.
- **Test runner** ([exercism/bqn-test-runner](https://github.com/exercism/bqn-test-runner)): still the template, apart from a Dockerfile. In Sept 2026 Exercism turned off its automated dependency updates because the repo is inactive.
- **Contributions are paused** (`pause-community-contributions.yml`). Talk to Exercism on the forum before starting work.

## Track repo

- [x] **Fix the example solution.** [`.meta/example.bqn`](exercises/practice/hello-world/.meta/example.bqn) assigned a string to the function name `Hello_world`, so CBQN stopped at its first line with "Role of the two sides in assignment must match". It was never updated when the stub became a function. Now `Hello_world ⇐ {𝕊: "Hello, World!"}`.
- [ ] **Delete [`unit.bqn`](unit.bqn).** Nothing uses it, the tests use plain `!` lines instead (see below), and it doesn't parse (CBQN: "Double subjects"):
  - In `_assert_eq_`, `"Got: "(•Repr fr)∾…` puts two subjects side by side.
  - In `_must_fail`, `{•Show "Test passed", p↩1}` is an immediate block. It runs while the operands are evaluated, before `𝔽` is called, so it always prints "Test passed" and sets `p` to 1.
  - The header `w 𝔽 _𝕣 x:` only accepts calls with a left argument, and `𝔽⎊… 𝕩` drops `w` anyway.
  - `{¬p? …}` has no fallback body. Since `p` is always 1, it errors on every call ("No header matched arguments").
- [x] **Make the file names agree.** `config.json` now uses `%{snake_slug}.bqn` and `%{snake_slug}_test.bqn`, matching `hello_world.bqn`.
- [ ] **Write [`bin/test`](bin/test).** Today it only has TODO loops. It should copy each example over the stub and run the tests.
- [ ] **Fill in [`.github/workflows/test.yml`](.github/workflows/test.yml).** It still has `<image-name>` and `<track>` placeholders, and the README's test badge points to a workflow that doesn't exist.
- [ ] **`config.json` tags:** add `paradigm/array` and `platform/linux`, `platform/mac` and `platform/windows`. Fill in `key_features`.
- [ ] **Docs:** write ABOUT, INSTALLATION and TESTS, and `exercises/shared/.docs/help.md` and `tests.md`; all are TODOs. INSTALLATION should cover typing glyphs (the `\` prefix keymap and editor plugins). Check how Exercism's online editor handles BQN glyph input.
- [ ] **Exercises:** Exercism expects 20+ practice exercises besides `hello-world`. `leap` is done.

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
- [ ] Version 1 output (one pass or fail for the whole run) is enough to launch; Uiua does that. Per-test (version 2) results need the harness above.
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
