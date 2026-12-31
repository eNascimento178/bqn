# TODO: test generator

## Tags in the style of BQN

The statements come from Jinja (`for … in`, `if`), which reads oddly in a BQN template.
Use BQN primitives instead, as BQN would write them:

| Now | Idea | Why |
|---|---|---|
| `{% for t in tests %}` | `{% tests ¨ t %}` | `¨` runs the block on each element; `t` names the element, and can still be a pattern such as `i‿x` |
| `{% if e %}` | `{% e ⍟ %}` | `⍟` with a boolean applies the block once or not at all |

Open questions:

- `else`: `⍟` has none. Maybe `{% e ◶ %}` with one block for each value, in the way `◶` chooses a function by index.
- `end` could stay as it is.
- It changes the `Statement` function of `template.bqn`, its tests in `template_test.bqn`, the README and all 114 templates. The generated test files should not change, so `bin/test_generator.bqn --check` tells whether the move is complete.
