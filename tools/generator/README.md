# BQN track test generator

Writes the test file of a practice exercise from its canonical data and a template.
It follows the [J track's generator](https://github.com/exercism/j/tree/main/tools/generator): a Jinja-like template, with plain BQN inside the tags.

## Usage

```
bqn bin/test_generator.bqn leap hamming    # the named exercises
bqn bin/test_generator.bqn                 # every exercise that has a template
bqn bin/test_generator.bqn --check         # write nothing; exit with 1 if a test file is out of date
bqn tools/generator/template_test.bqn      # tests of the template engine
```

It can be run from any folder. `canonical-data.json` is read from the first of:

1. `problem-specifications/` in this repository;
2. `problem-specifications/` next to this repository;
3. GitHub, with `curl`.

Only the cases listed in the exercise's `.meta/tests.toml` are used, without those marked `include = false`.

## Templates

The template of an exercise is `.meta/template.bqn.tmpl`. This is the one of `leap`:

```
⟨assert⟩ ← •Import "unittest.bqn"
⟨Leap_year⟩ ← •Import "leap.bqn"

suite ⇐ ⟨
{% for t in tests %}
  {
    description ⇐ {{ t.desc }}
    Test ⇐ {𝕊 ·: {{ Lit t.expected }} assert.ShouldEqual Leap_year {{ Lit t.In "year" }}}
  }
{% end %}
⟩
```

The test file is a suite of [BQN-unittest](https://github.com/eNascimento178/BQN-unittest/tree/exercism) (each exercise has a copy of `unittest.bqn`, see `bin/update-unittest`), as the test runner runs it.
Error cases use `w F assert._shouldFailWith_ {{ t.message }} x`, and floats `expected tolerance assert._shouldEqualWithin F x`.

### Layout

The test runner takes the code of each test from the text of the file, so the generator refuses to write a file, with an error that names the exercise, unless:

- each test is between a line `  {` and a line `  }`, with exactly two spaces before the bracket;
- every line inside a test that is not empty has at least four spaces before it;
- there is one test for each case in `tests.toml`, in order, and each has one `    description ⇐ ` line, with the description of its case (`t.desc` or `t.fullDescr`), and one `    Test ⇐ ` line.

| Tag | Does |
|---|---|
| `{% for t in e %}` … `{% end %}` | repeats the block for each element of the list `e`; `t` can also be a pattern, such as `i‿x` |
| `{% if e %}` … `{% else %}` … `{% end %}` | keeps one of the blocks; `e` must be 1 or 0, and `else` is optional |
| `{{ e }}` | writes the value of a BQN expression: a string as it is, a number as BQN writes it |
| `{# text #}` | a comment |
| `{% raw %}` … `{% endraw %}` | keeps what is between them as text, tags included |

A line that holds only a `{% %}` or `{# #}` tag leaves no line in the output.

### Escaping

As in Jinja:

- A single `{` or `}` in the text needs no escape: `F ← {𝕩+1}` stays as it is.
- To write an opening mark, put it in a string, `{{ "{{" }}`, or use `{% raw %}{{𝕩}𝕩}{% endraw %}`. Write `{% endraw %}` exactly like this, with one space on each side.
- Inside `{{ }}` and `{% %}`, marks in strings and characters are ignored, and inside `{{ }}` nested blocks may touch the end: `{{ {{𝕩+1}𝕩}n}}`.

### Names in a template

| Name | Contains |
|---|---|
| `slug` | the exercise's slug |
| `tests` | the list of tests |
| `groups` | the tests by top-level group of the canonical data: a list of lists of tests |

### Groups

The canonical data puts its cases in groups, which often have their own kind of check.
Instead of an `if` on `t.property`, a template can go through each group with its own pattern, as in the J track:

```
{% for t in 0⊑groups %}
  …
{% end %}
{% for t in 1⊑groups %}
  …
{% end %}
```

- `groups` has one element for each element of the top-level `cases`, in order. Groups nested deeper are flattened into their top-level group, and a case outside any group is a group of its own.
- A group whose cases are all left out in `tests.toml` is kept as an empty list, so the others keep their index.
- `t.order` counts across all groups, and the Layout check still wants every case, in order, so go through the groups in order and leave none out unless it is empty.
- `tests` is all groups joined: use it when one pattern fits every case.

### Fields of a test `t`

| Field | Contains |
|---|---|
| `t.desc` | the description as a string literal |
| `t.fullDescr` | the same for `property: description`, for exercises whose descriptions repeat |
| `t.description`, `t.property`, `t.uuid` | as in the canonical data |
| `t.In "year"` | the input called `year` |
| `t.inputs`, `t.names` | all the input values, and their names |
| `t.expected` | the expected value |
| `t.Out "A"` | one key of the expected value, when it is an object |
| `t.error` | 1 if the test expects an error |
| `t.message` | the error message as a string literal, `""` if there is none |
| `t.order` | the number of the test, from 1 |

### Helpers

| Helper | Does | Example |
|---|---|---|
| `Lit` | the literal of a value | `Lit -3` writes `¯3`; `true` becomes `1`, `null` becomes `@` |
| `Rows` | the literal of a list of rows, as a table | `>⟨1‿2, 4‿3⟩`, or `0‿0⥊0` when it is empty |
| `Table` | the same as a `[…]` table on several lines, for a field of a test: one row per line, six spaces in | `cells ⇐ {{ Table t.In "matrix" }}` |
| `Quote` | a string as a literal; control characters, such as tab and newline, become `@+n`, so a string stays on one line | `"say ""hi"""`, `("a"∾(@+⟨10⟩)∾"b")` |
| `Name` | a property as a function name | `isPangram` becomes `Is_pangram` |
| `True` | 1 if a value is JSON's `true` | `{% if True t.expected %}` |

## Files

| File | Role |
|---|---|
| `bin/test_generator.bqn` | the command line |
| `generate.bqn` | reads the canonical data and `tests.toml`, and builds what a template sees, and checks the layout of the file |
| `helpers.bqn` | the helpers |
| `template.bqn` | the template engine; it knows nothing about Exercism |
| `template_test.bqn` | tests of the engine |
| `json.bqn` | JSON parser, copied from [bqn-libs](https://github.com/mlochbaum/bqn-libs) (ISC licence) |

The engine compiles a template to one BQN block and evaluates it with `•BQN`.
Text goes into a list, so nothing in it has to be escaped.

## Limits

- BQN numbers are doubles. Larger whole numbers in the canonical data are rounded, so leave those cases out in `tests.toml`, or check that the rounded value is what you want (as in `grains`).
- JSON's `[]` and `""` are told apart by their fill; both match any empty list in a test.
