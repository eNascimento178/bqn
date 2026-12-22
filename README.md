# Exercism BQN Track

[![configlet](https://github.com/exercism/bqn/workflows/configlet/badge.svg)](https://github.com/exercism/bqn/actions?query=workflow%3Aconfiglet) [![tests](https://github.com/exercism/bqn/workflows/test/badge.svg)](https://github.com/exercism/bqn/actions?query=workflow%3Atest)

Exercism exercises in [BQN](https://mlochbaum.github.io/BQN/doc/index.html).

## Testing

To test the exercises, run `./bin/test` (it needs `bqn` and `jq`).
This command will iterate over all exercises and check that the stub fails every test and that the exemplar/example implementation passes all the tests.

The tests use the test framework `unittest.bqn` from [BQN-unittest](https://github.com/eNascimento178/BQN-unittest/tree/exercism), the one the [test runner](https://github.com/exercism/bqn-test-runner) uses.
Every exercise has its own copy, listed in `files.editor` of its `.meta/config.json`, so students get it with the exercise. The test file imports it as `"unittest.bqn"`, so one exercise's tests run with:

```shell
$ cd exercises/practice/leap
$ bqn unittest.bqn leap_test.bqn
```

All the copies are the same: `./bin/test` checks it.
To change them all to another version of BQN-unittest, run `./bin/update-unittest <branch, tag or commit>`, or the workflow "BQN / Update unittest.bqn" from the Actions tab, which also runs the tests and opens a pull request.
Run `./bin/update-unittest` after adding an exercise, to give it its copy.

See [docs/TESTS.md](docs/TESTS.md) for the format.

### Generating tests

The test files are generated from the canonical data and a template, by a generator written in BQN:

```shell
$ bqn bin/test_generator.bqn leap
```

See [tools/generator/README.md](tools/generator/README.md).

The state of the track, the list of exercises and concepts, and what is left to do are in [TODO.md](TODO.md).

### Track linting

[`configlet`](https://exercism.org/docs/building/configlet) is an Exercism-wide tool for working with tracks. You can download it by running:

```shell
$ ./bin/fetch-configlet
```

Run its [`lint` command](https://exercism.org/docs/building/configlet/lint) to verify if all exercises have all the necessary files and if config files are correct:

```shell
$ ./bin/configlet lint

The lint command is under development.
Please re-run this command regularly to see if your track passes the latest linting rules.

Basic linting finished successfully:
- config.json exists and is valid JSON
- config.json has these valid fields:
    language, slug, active, blurb, version, status, online_editor, key_features, tags
- Every concept has the required .md files
- Every concept has a valid links.json file
- Every concept has a valid .meta/config.json file
- Every concept exercise has the required .md files
- Every concept exercise has a valid .meta/config.json file
- Every practice exercise has the required .md files
- Every practice exercise has a valid .meta/config.json file
- Required track docs are present
- Required shared exercise docs are present
```
