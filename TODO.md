# TODO: state of the BQN track

Review from December 2026. The findings first came from reading the code against the [BQN spec](https://mlochbaum.github.io/BQN/spec/index.html). The track-repo ones were later checked with CBQN (in WSL); the test runner was not.

## What this draft adds

Made by Claude Code on 15 December 2026, for review, and extended on 22 December 2026 with 93 more practice exercises: every one in problem-specifications that fits BQN (see "Exercises left out" for the others). Everything below was run with CBQN in WSL.

| Part | State |
|---|---|
| 113 practice exercises | every example solution passes its tests, and every stub fails them |
| 26 concepts | each with a concept exercise, with status `wip`: every exemplar passes its tests, and every stub fails them |
| Test generator | writes all the test files; `leap` comes out identical to the hand-written one |
| Test format | the suites of [BQN-unittest](https://github.com/eNascimento178/BQN-unittest/tree/exercism), as the [test runner](https://github.com/exercism/bqn-test-runner) expects them (see "Test files") |

The first commit of the draft is a copy of the uncommitted work that was on `main`: `leap`, the test format, `bin/test` and this file.
`main` itself was not changed.

The earlier drafts of a test framework, in `tools/unittest`, were removed on 30 December 2026: [BQN-unittest](https://github.com/eNascimento178/BQN-unittest/tree/exercism) replaces them. They are still in the git history (commit `c22c1dc`).

- [ ] Sync 11 exercises with the newer canonical data, and generate their tests again: bob, bowling, flatten-array, isbn-verifier, leap, line-up, list-ops, pig-latin, protein-translation, simple-cipher and state-of-tic-tac-toe.

### How to check it

```
./bin/test                                  # all exercises: stubs fail every test, example solutions pass them all
./bin/test luhn                             # one exercise
cd exercises/practice/luhn && bqn unittest.bqn luhn_test.bqn   # the stub, as a student sees it
bqn bin/test_generator.bqn --check          # are the test files what the generator writes?
bqn tools/generator/template_test.bqn       # the template engine
```

### Exercises

All of them come from problem-specifications and follow the format described below.
Each one has a stub, an example solution, a template, the generated tests and an `instructions.append.md` with its arguments and result.

| Exercise | Difficulty | Calls | Practices | Would need first | Notes |
|---|---|---|---|---|---|
| [Difference of Squares](exercises/practice/difference-of-squares) | 1 | `Square_of_sum n`, `Sum_of_squares n`, `Difference_of_squares n` | folds | arrays, numbers | The third one is a train of the first two. |
| [Eliud's Eggs](exercises/practice/eliuds-eggs) | 1 | `Egg_count number` | bases | numbers, folds |  |
| [High Scores](exercises/practice/high-scores) | 1 | `Scores scores`, `Latest scores`, `Personal_best scores`, `Personal_top_three scores` | sorting, folds | grouping | The four cases that change the scores after a call are left out: BQN values can't change. |
| [Micro Blog](exercises/practice/micro-blog) | 1 | `Truncate phrase` | arrays | characters |  |
| [Resistor Color](exercises/practice/resistor-color) | 1 | `Color_code color`, `Colors @` | searching |  | `Colors` ignores its argument. |
| [Resistor Color Duo](exercises/practice/resistor-color-duo) | 1 | `Value colors` | searching, bases | numbers |  |
| [Reverse String](exercises/practice/reverse-string) | 1 | `Reverse value` | arrays | basics, characters | The example is just `⌽`. The two grapheme-cluster cases are left out: a BQN string is a list of code points. |
| [RNA Transcription](exercises/practice/rna-transcription) | 1 | `To_rna dna` | searching | characters, selection | Index-of followed by select. |
| [Two-Fer](exercises/practice/two-fer) | 1 | `Two_fer name` | characters, blocks | basics, arrays | No name is `@`; the example uses a case header. |
| [Acronym](exercises/practice/acronym) | 2 | `Abbreviate phrase` | booleans, characters | searching |  |
| [Darts](exercises/practice/darts) | 2 | `x Score y` | booleans | numbers, folds |  |
| [ETL](exercises/practice/etl) | 2 | `Transform legacy` | mapping, sorting | characters | No maps: both formats are lists of pairs, and the result is sorted by letter. |
| [Grains](exercises/practice/grains) | 2 | `Square n`, `Total @` | numbers, errors | folds | Error cases. The total is rounded to 2⋆64, because numbers are doubles. |
| [Hamming](exercises/practice/hamming) | 2 | `strand1 Distance strand2` | booleans, folds | characters | Error cases. The tests check the message, so the example checks the lengths with `!`. |
| [Isogram](exercises/practice/isogram) | 2 | `Is_isogram phrase` | searching, selection, sets | characters, folds | Monadic `∊`. |
| [Line Up](exercises/practice/line-up) | 2 | `name Format number` | formatting | numbers, characters |  |
| [Nucleotide Count](exercises/practice/nucleotide-count) | 2 | `Nucleotide_counts strand` | cells, errors | characters, mapping | Returns the four counts as a list in the order A, C, G, T, not a map. Error case. |
| [Pangram](exercises/practice/pangram) | 2 | `Is_pangram sentence` | searching | characters, folds |  |
| [Proverb](exercises/practice/proverb) | 2 | `Recite strings` | cells, text | characters |  |
| [Raindrops](exercises/practice/raindrops) | 2 | `Convert n` | selection | numbers, characters, formatting | Replicate with booleans, then choose between two values. |
| [Resistor Color Trio](exercises/practice/resistor-color-trio) | 2 | `Label colors` | searching, numbers |  |  |
| [Rotational Cipher](exercises/practice/rotational-cipher) | 2 | `text Rotate shiftKey` | characters, under | numbers |  |
| [Space Age](exercises/practice/space-age) | 2 | `planet Age seconds` | numbers, errors |  | Error case for an unknown planet. |
| [Square Root](exercises/practice/square-root) | 2 | `Square_root radicand` | loops, numbers | conditionals | Without `√` or `⋆`. |
| [Sum of Multiples](exercises/practice/sum-of-multiples) | 2 | `factors Sum limit` | sets, numbers | searching |  |
| [Triangle](exercises/practice/triangle) | 2 | `Equilateral sides`, `Isosceles sides`, `Scalene sides` | trains | folds, booleans | Descriptions repeat between the three, so the tests show `property: description`. |
| [Allergies](exercises/practice/allergies) | 3 | `score Allergic_to item`, `List score` | bases, selection | booleans |  |
| [Anagram](exercises/practice/anagram) | 3 | `subject Find_anagrams candidates` | sorting, mapping | grouping | The Greek case is left out: BQN has no case mapping outside ASCII. |
| [Armstrong Numbers](exercises/practice/armstrong-numbers) | 3 | `Is_armstrong_number n` | folds, formatting | numbers, characters | The two cases above 2⋆53 are left out. |
| [Atbash Cipher](exercises/practice/atbash-cipher) | 3 | `Encode phrase`, `Decode phrase` | characters, under | grouping |  |
| [Binary Search](exercises/practice/binary-search) | 3 | `array Find value` | blocks, conditionals |  | Error cases. |
| [Bob](exercises/practice/bob) | 3 | `Response heyBob` | conditionals, characters | under |  |
| [Bottle Song](exercises/practice/bottle-song) | 3 | `startBottles Recite takeDown` | text | characters, mapping, under |  |
| [Clock](exercises/practice/clock) | 3 | `Create hour‿minute`, `hour‿minute Add value`, `hour‿minute Subtract value`, `clock1 Equal clock2` | numbers, modifiers | characters | No objects: a clock is `hour‿minute`. |
| [Collatz Conjecture](exercises/practice/collatz-conjecture) | 3 | `Steps n` | conditionals, errors | blocks | Recursion with a case header. Error cases. |
| [Custom Set](exercises/practice/custom-set) | 3 | `Empty set`, `set Contains element`, `set1 Subset set2`, `set1 Disjoint set2`, `set1 Equal set2`, `set Add element`, `set1 Intersection set2`, `set1 Difference set2`, `set1 Union set2` | sets, trains | searching | A set is a list; the results that are sets are compared sorted. |
| [D&D Character](exercises/practice/dnd-character) | 3 | `Modifier score`, `Ability @`, `Character @` | random | numbers, folds | Random results are checked by their properties. `Character` returns a namespace, as in the test runner's example. Two cases are left out: BQN values can't change. |
| [Diamond](exercises/practice/diamond) | 3 | `Rows letter` | mapping, tables | characters |  |
| [Flatten Array](exercises/practice/flatten-array) | 3 | `Flatten array` | blocks, arrays |  | A null value is `@`. |
| [Grade School](exercises/practice/grade-school) | 3 | `Add students`, `Roster students`, `students Grade desiredGrade` | sets, sorting | searching, grouping | No school object: each function takes all the `name‿grade` pairs added, in order. One case is left out: its expected value is neither the roster nor a grade. |
| [House](exercises/practice/house) | 3 | `startVerse Recite endVerse` | text, arrays | characters |  |
| [ISBN Verifier](exercises/practice/isbn-verifier) | 3 | `Is_valid isbn` | characters | folds |  |
| [Kindergarten Garden](exercises/practice/kindergarten-garden) | 3 | `diagram Plants student` | searching, selection |  |  |
| [Largest Series Product](exercises/practice/largest-series-product) | 3 | `digits Largest_product span` | cells, errors |  | Error cases. |
| [Matching Brackets](exercises/practice/matching-brackets) | 3 | `Is_paired value` | folds, conditionals |  |  |
| [Matrix](exercises/practice/matrix) | 3 | `string Row index`, `string Column index` | tables, formatting | characters, cells |  |
| [Nth Prime](exercises/practice/nth-prime) | 3 | `Prime number` | loops, booleans | selection, under | Error case. |
| [Perfect Numbers](exercises/practice/perfect-numbers) | 3 | `Classify number` | numbers, sets | selection | Error cases. |
| [Phone Number](exercises/practice/phone-number) | 3 | `Clean phrase` | errors | characters | Error cases. |
| [Prime Factors](exercises/practice/prime-factors) | 3 | `Factors value` | loops, numbers | conditionals |  |
| [Protein Translation](exercises/practice/protein-translation) | 3 | `Proteins strand` | errors, recursion | searching | Error cases. |
| [Queen Attack](exercises/practice/queen-attack) | 3 | `Create row‿column`, `white Can_attack black` | errors, booleans |  | Error cases. |
| [Roman Numerals](exercises/practice/roman-numerals) | 3 | `Roman number` | recursion | blocks, searching |  |
| [Scrabble Score](exercises/practice/scrabble-score) | 3 | `Score word` | searching, selection | characters, folds |  |
| [Secret Handshake](exercises/practice/secret-handshake) | 3 | `Commands number` | bases, selection | numbers |  |
| [Series](exercises/practice/series) | 3 | `series Slices sliceLength` | cells, errors |  | Error cases. |
| [Sieve](exercises/practice/sieve) | 3 | `Primes limit` | loops, under | booleans, selection |  |
| [Strain](exercises/practice/strain) | 3 | `Predicate _keep list`, `Predicate _discard list` | modifiers, selection | blocks | 1-modifiers: `Predicate _keep list`. |
| [Sublist](exercises/practice/sublist) | 3 | `listOne Sublist listTwo` | sets, conditionals | searching | Returns a string, such as `"sublist"`. |
| [Twelve Days](exercises/practice/twelve-days) | 3 | `startVerse Recite endVerse` | text, under | arrays, characters |  |
| [Affine Cipher](exercises/practice/affine-cipher) | 4 | `a‿b Encode phrase`, `a‿b Decode phrase` | under, modifiers | numbers, characters | Error case: `a` and 26 must be coprime. |
| [All Your Base](exercises/practice/all-your-base) | 4 | `Rebase inputBase‿digits‿outputBase` | bases, recursion | numbers, errors | The three inputs are one list. Error cases. |
| [Baffling Birthdays](exercises/practice/baffling-birthdays) | 4 | `Shared_birthday birthdates`, `Random_birthdates groupSize`, `Estimated_probability_of_shared_birthday groupSize` | random, formatting, sets | numbers, searching | The random cases are checked by their properties, and the probability within one percentage point. |
| [Binary Search Tree](exercises/practice/binary-search-tree) | 4 | `Data treeData`, `Sorted_data treeData` | recursion, blocks | conditionals | A tree is `data‿left‿right`, or `⟨⟩` when empty. |
| [Complex Numbers](exercises/practice/complex-numbers) | 4 | `Real z`, `Imaginary z`, `z1 Add z2`, `z1 Sub z2`, `z1 Mul z2`, `z1 Div z2`, `Abs z`, `Conjugate z`, `Exp z` | trains, modifiers | numbers | A complex number is `real‿imag`; results are compared with a tolerance. |
| [Crypto Square](exercises/practice/crypto-square) | 4 | `Ciphertext plaintext` | tables, text | arrays, cells |  |
| [Flower Field](exercises/practice/flower-field) | 4 | `Annotate garden` | cells | characters |  |
| [Food Chain](exercises/practice/food-chain) | 4 | `startVerse Recite endVerse` | text | characters, conditionals |  |
| [Hangman](exercises/practice/hangman) | 4 | `word Guess guesses` | folds, under | conditionals | No game object: `Guess` gets all the guesses at once. Error cases. |
| [Intergalactic Transmission](exercises/practice/intergalactic-transmission) | 4 | `Transmit_sequence message`, `Decode_message message` | bases, grouping | numbers | Hex bytes become numbers from 0 to 255. Error case. |
| [Killer Sudoku Helper](exercises/practice/killer-sudoku-helper) | 4 | `Combinations sum‿size‿exclude` | bases, mapping | selection |  |
| [List Ops](exercises/practice/list-ops) | 4 | `list1 Append list2`, `Concat lists`, `Function _filter list`, `Length list`, `Function _map list`, `initial Function _foldl list`, `initial Function _foldr list`, `Reverse list` | modifiers, recursion | folds, blocks | `_filter`, `_map`, `_foldl` and `_foldr` are 1-modifiers. The example can't use the primitives it reimplements. |
| [Luhn](exercises/practice/luhn) | 4 | `Valid value` | conditionals | characters, folds, selection |  |
| [Pascal's Triangle](exercises/practice/pascals-triangle) | 4 | `Rows count` | trains | arrays, conditionals | Returns a list of lists. `⍟` with a list gives every step. |
| [Pig Latin](exercises/practice/pig-latin) | 4 | `Translate phrase` | text | characters, searching |  |
| [Pythagorean Triplet](exercises/practice/pythagorean-triplet) | 4 | `Triplets_with_sum n` | selection, mapping | numbers |  |
| [Rail Fence Cipher](exercises/practice/rail-fence-cipher) | 4 | `msg Encode rails`, `msg Decode rails` | sorting | selection, grouping |  |
| [Rational Numbers](exercises/practice/rational-numbers) | 4 | `r1 Add r2`, `r1 Sub r2`, `r1 Mul r2`, `r1 Div r2`, `Abs r`, `r Exprational n`, `x Expreal r`, `Reduce r` | numbers, blocks |  | A rational number is `num‿den`. |
| [Robot Simulator](exercises/practice/robot-simulator) | 4 | `Create position‿direction`, `robot Move instructions` | folds | conditionals | No objects: a robot is `position‿direction`. |
| [Saddle Points](exercises/practice/saddle-points) | 4 | `Saddle_points matrix` | cells, tables | folds |  |
| [Simple Cipher](exercises/practice/simple-cipher) | 4 | `Key @`, `key Encode plaintext`, `key Decode ciphertext` | random, characters | numbers | The random key is checked by its properties. |
| [Word Count](exercises/practice/word-count) | 4 | `Count_words sentence` | grouping, sets | characters, under | No maps: a list of `word‿count` pairs, sorted by word. |
| [Yacht](exercises/practice/yacht) | 4 | `dice Score category` | conditionals | grouping |  |
| [Book Store](exercises/practice/book-store) | 5 | `Total basket` | sorting | folds, grouping |  |
| [Change](exercises/practice/change) | 5 | `coins Find_fewest_coins target` | conditionals, blocks | folds | Error cases. |
| [Conway's Game of Life](exercises/practice/game-of-life) | 5 | `Tick matrix` | cells | arrays, folds, booleans | Tables in and out; windows of 3‿3 over a padded board. |
| [Knapsack](exercises/practice/knapsack) | 5 | `maximumWeight Maximum_value items` | folds, arrays |  | An item is `weight‿value`. |
| [OCR Numbers](exercises/practice/ocr-numbers) | 5 | `Convert rows` | tables, cells | searching | Error cases. |
| [Relative Distance](exercises/practice/relative-distance) | 5 | `familyTree Degree_of_separation personA‿personB` | booleans, tables | conditionals | No maps: the family tree is a list of `parent‿children` pairs. `@` when not related. |
| [Run-Length Encoding](exercises/practice/run-length-encoding) | 5 | `Encode string`, `Decode string` | grouping, formatting | characters, mapping, conditionals | The consistency case tests `Decode Encode`. |
| [Say](exercises/practice/say) | 5 | `Say number` | text, bases | characters, conditionals | Error cases. |
| [Spiral Matrix](exercises/practice/spiral-matrix) | 5 | `Spiral_matrix size` | folds, grouping | arrays, selection | Returns a table, and `0‿0⥊0` for size 0. |
| [State of Tic-Tac-Toe](exercises/practice/state-of-tic-tac-toe) | 5 | `Gamestate board` | booleans, cells | errors | Error cases for impossible boards. |
| [Tournament](exercises/practice/tournament) | 5 | `Tally rows` | formatting, sorting, text | characters, grouping |  |
| [Transpose](exercises/practice/transpose) | 5 | `Transpose lines` | arrays, tables | cells |  |
| [Variable Length Quantity](exercises/practice/variable-length-quantity) | 5 | `Encode integers`, `Decode integers` | bases, recursion | numbers, grouping | Error cases. |
| [Wordy](exercises/practice/wordy) | 5 | `Answer question` | text, formatting | folds, errors | Error cases. |
| [Bowling](exercises/practice/bowling) | 6 | `previousRolls Roll pins`, `Score rolls` | conditionals, blocks | errors | No game object: the game is the list of rolls, and `Roll` returns it with the new roll. Error cases. |
| [Camicia](exercises/practice/camicia) | 6 | `playerA Simulate_game playerB` | loops | blocks, conditionals, under | Returns `status‿cards‿tricks`. |
| [Connect](exercises/practice/connect) | 6 | `Winner board` | cells, loops | booleans | The board is a list of strings, as in problem-specifications. |
| [Dominoes](exercises/practice/dominoes) | 6 | `Can_chain dominoes` | recursion | blocks, conditionals | A search with backtracking. |
| [Go Counting](exercises/practice/go-counting) | 6 | `x‿y Territory board`, `Territories board` | tables, loops | booleans, cells | A point is `x‿y`; `Territories` returns three lists of points. Error cases. |
| [Palindrome Products](exercises/practice/palindrome-products) | 6 | `min Smallest max`, `min Largest max` | formatting, loops | numbers, conditionals | Returns `value‿factors`, or `⟨@, ⟨⟩⟩` when there is none. Error cases. |
| [Prism](exercises/practice/prism) | 6 | `start Find_sequence prisms` | loops | numbers, conditionals | Results are compared with a tolerance. |
| [Rectangles](exercises/practice/rectangles) | 6 | `Rectangles strings` | tables, mapping | booleans |  |
| [Satellite](exercises/practice/satellite) | 6 | `preorder Tree_from_traversals inorder` | recursion | blocks, searching | A tree is `value‿left‿right`, or `⟨⟩` when empty. Error cases. |
| [Two Bucket](exercises/practice/two-bucket) | 6 | `Measure bucketOne‿bucketTwo‿goal‿startBucket` | loops, sets | blocks, searching | The four inputs are one list; returns `moves‿goalBucket‿otherBucket`. Error cases. |
| [Word Search](exercises/practice/word-search) | 6 | `grid Search wordsToSearchFor` | mapping, tables | selection | Positions are `row‿column` from 1; `⟨⟩` when a word is not found. |
| [Forth](exercises/practice/forth) | 7 | `Evaluate instructions` | blocks, conditionals | errors, formatting | User-defined words are kept in a list of pairs while the program runs. Error cases. |
| [Poker](exercises/practice/poker) | 7 | `Best_hands hands` | sorting, trains | grouping |  |
| [POV](exercises/practice/pov) | 7 | `tree From_pov from`, `tree Path_to from‿to` | recursion, errors | blocks, conditionals | A tree is `label‿children`. The tests sort the children, so their order doesn't matter. Error cases: the canonical data has no messages, so the tests use those of other tracks, "Tree could not be reoriented" and "No path found". |
| [Zebra Puzzle](exercises/practice/zebra-puzzle) | 7 | `Drinks_water @`, `Owns_zebra @` | mapping, sets | selection | Both functions ignore their argument; the answer must be searched, not written by hand. |
| [Alphametics](exercises/practice/alphametics) | 8 | `Solve puzzle` | recursion | conditionals, searching, under, loops | No maps: a list of `letter‿digit` pairs sorted by letter, or `⟨⟩` when there is no solution. |

`config.json` has the "practices" column: one to three concepts that the example solution is mostly about.
`configlet lint` warns when a concept is in more than 10 `practices` arrays, so each of the 26 concepts is practised by at most 10 exercises, and every exercise practises at least one (`hello-world` practises basics, and `leap` numbers and booleans).
The "would need first" column has the other concepts that the example solution uses. The `prerequisites` in `config.json` come from [`SYLLABUS.md`](SYLLABUS.md). `configlet lint` warns that no concept exercise teaches them, until the status of the concept exercises is no longer `wip`.
[`SYLLABUS.md`](SYLLABUS.md) lists the exercises again, under the last concept they need.

Where problem-specifications uses objects or maps, the exercises use lists: pairs instead of maps, and plain values instead of objects whose state changes (the game is the list of rolls in `bowling`, for example).
Test cases are left out only where BQN can't express them; `tests.toml` has `include = false` and a comment for each.

### Exercises left out

These are the problem-specifications exercises that are not deprecated and are not in the track.
The 12 deprecated ones were skipped too.

| Exercise | Why it doesn't fit |
|---|---|
| bank-account | An account whose balance changes across calls, opened and closed; BQN values can't change. |
| circular-buffer | A buffer that is read and written in place across calls. |
| dot-dsl | A builder DSL whose result is nested maps of attributes. |
| error-handling | No canonical data: it is about each language's own error mechanisms. |
| gigasecond | Needs dates and times, and BQN has no date library. |
| grep | Reads files and takes command-line flags. |
| ledger | A refactoring exercise (it needs a messy working stub), with locale, currency and date formatting. |
| lens-person | No canonical data: it is about lens libraries for records. |
| linked-list | A doubly linked list changed in place. |
| markdown | A refactoring exercise: it needs a messy working stub to refactor. |
| meetup | Needs dates and weekdays, and BQN has no date library. |
| paasio | No canonical data: it wraps I/O objects to count reads and writes. |
| parallel-letter-frequency | It is about concurrency, which BQN doesn't have. |
| piecing-it-together | Records with optional fields in and out; without maps, every test would need its own encoding. |
| react | Reactive cells with callbacks that fire when values change. |
| rest-api | A JSON API over a database of users that changes. |
| robot-name | No canonical data: random names that must be unique across robots and resets. |
| sgf-parsing | The result is a tree of property maps; without maps it becomes hard to read. |
| simple-linked-list | A linked list object; in BQN it would just be a list. |
| split-second-stopwatch | A stopwatch object whose state changes across calls. |
| swift-scheduling | Needs dates and times, and BQN has no date library. |
| tree-building | A refactoring exercise: it needs a messy working stub to refactor. |
| zipper | Moves a focus around a tree and edits it, through about a dozen operations; without objects every call returns the whole zipper. |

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
| [Under](concepts/under/about.md) | Under applies a function to one part of an array, and puts the result back in its place. |
| [Sorting](concepts/sorting/about.md) | Sort and grade put elements in order, and grade can order one list by the keys in another. |
| [Sets](concepts/sets/about.md) | A list can be a set: deduplicate, member of and find answer the usual questions about sets. |
| [Number bases](concepts/bases/about.md) | Whole division and remainder split a number into digits or bits, and a fold puts them back together. |
| [Formatting and parsing](concepts/formatting/about.md) | `•Fmt` turns values into text, `•ParseFloat` reads numbers back, and take pads text into columns. |
| [Random numbers](concepts/random/about.md) | `•rand` gives random numbers, and random results are checked by their properties. |
| [Recursion](concepts/recursion/about.md) | A function calls itself on a smaller problem, and a case header or a predicate ends the recursion. |
| [Loops](concepts/loops/about.md) | `•_while_` repeats a step while a condition holds, and `↩` changes the names that the step works on. |
| [Modifiers](concepts/modifiers/about.md) | Modifiers take functions as operands: some combine two functions, and blocks with `𝔽` or `𝔾` are new modifiers. |
| [Text](concepts/text/about.md) | Strings are split into words and lines, and put together again from templates. |
| [Tables](concepts/tables/about.md) | Merge, reshape and transpose build tables, and the positions and neighbours of their elements are arrays too. |

The last 11 were added so that every exercise can practise a concept within the limit of 10 exercises per concept that `configlet lint` checks, and because the exercises use these topics a lot.
Some go deeper into something an earlier concept shows briefly: `⌾` is in Selection, `∧` and `⍋` in Booleans and Grouping, `⍷` and `∊` in Searching, `𝕊` in Blocks and `⊸` and `⟜` in Trains.

### Test generator

`bin/test_generator.bqn`, described in [`tools/generator/README.md`](tools/generator/README.md).
It follows the J generator: a template per exercise in `.meta/template.bqn.tmpl`, with plain BQN inside the tags, filtered by `tests.toml`.

Differences from the J generator:

- `for`, `if`, `else` and `end` are tags of the template language, because BQN has no such statements.
- It can write all exercises at once, and `--check` can be used in CI.
- Error cases check the canonical message with `assert._shouldFailWith_`, as described under "Test files".
- It checks that the file has the layout the test runner reads the code of each test from (see "Test files").
- The JSON parser is a copy of bqn-libs' `json.bqn`.
- `Quote` writes control characters as `@+n` (`("a"∾(@+⟨10⟩)∾"b")`), so that a string stays on one line.

### To decide

- [ ] Names that follow the property literally are sometimes poor (`Convert`, `Valid`, `Score`). Keep the rule, or choose better names?
- [ ] `nucleotide-count` returns four numbers instead of the `key‿value` pairs of the mapping table below.
- [x] Long boards made long lines in `game-of-life`. With the suite format, the boards are fields of the test, one row per line, as in the test runner's example.
- [x] `authors`: `eNascimento178` stays in the concepts, because this branch won't be merged into the final track.
- [x] Concept exercises: one for each concept, written on 30 December 2026. Most of them tell stories of other tracks in new words, with smaller tasks. For those, `forked_from` in `.meta/config.json` names the original.
- [ ] Review the concept exercises, then change their status from `wip` to `beta`, and choose their `authors`.

## Where things stand

- **Track repo:** the setup is from Sept 2022, and the last real change was in Jan 2023 (razetime). Since then only bots and Exercism staff have committed.
- **Exercises:** `hello-world` (fixed), `leap` and the 113 listed above, all in the format below.
- **Test runner** ([bqn-test-runner](https://github.com/exercism/bqn-test-runner)): the local version runs suites of BQN-unittest and writes version 2 results, with the `test_code` of each test. Every exercise of this branch was run through it (example: pass, stub: fail).
- **Test runner** ([exercism/bqn-test-runner](https://github.com/exercism/bqn-test-runner)): still the template, apart from a Dockerfile. In Sept 2026 Exercism turned off its automated dependency updates because the repo is inactive.
- **Contributions are paused** (`pause-community-contributions.yml`). Talk to Exercism on the forum before starting work.

## Track repo

- [x] **Fix the example solution.** [`.meta/example.bqn`](exercises/practice/hello-world/.meta/example.bqn) assigned a string to the function name `Hello_world`, so CBQN stopped at its first line with "Role of the two sides in assignment must match". It was never updated when the stub became a function. Now `Hello_world ⇐ {𝕊: "Hello, World!"}`.
- [x] **Delete `unit.bqn`.** Nothing uses it (the tests now use BQN-unittest, see below), and it doesn't parse (CBQN: "Double subjects"):
  - In `_assert_eq_`, `"Got: "(•Repr fr)∾…` puts two subjects side by side.
  - In `_must_fail`, `{•Show "Test passed", p↩1}` is an immediate block. It runs while the operands are evaluated, before `𝔽` is called, so it always prints "Test passed" and sets `p` to 1.
  - The header `w 𝔽 _𝕣 x:` only accepts calls with a left argument, and `𝔽⎊… 𝕩` drops `w` anyway.
  - `{¬p? …}` has no fallback body. Since `p` is always 1, it errors on every call ("No header matched arguments").
- [x] **Make the file names agree.** `config.json` now uses `%{snake_slug}.bqn` and `%{snake_slug}_test.bqn`, matching `hello_world.bqn`.
- [x] **Write [`bin/test`](bin/test).** It had only TODO loops. It copies each example over the stub and runs the tests.
- [ ] **Fill in [`.github/workflows/test.yml`](.github/workflows/test.yml).** It still has `<image-name>` and `<track>` placeholders, and the README's test badge points to a workflow that doesn't exist.
- [ ] **`config.json` tags:** add `paradigm/array` and `platform/linux`, `platform/mac` and `platform/windows`. Fill in `key_features`.
- [ ] **Docs:** write ABOUT, INSTALLATION and TESTS, and `exercises/shared/.docs/help.md` and `tests.md`; all are TODOs. INSTALLATION should cover typing glyphs (the `\` prefix keymap and editor plugins). Check how Exercism's online editor handles BQN glyph input.
- [x] **Exercises:** Exercism expects 20+ practice exercises besides `hello-world`. `leap` and 113 more are done.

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
| `{"error": …}` | the solution raises with `!` and the canonical message; the test checks the message |
| unordered results | the test sorts with `∧` before comparing; maps become a list of `key‿value` pairs |
| objects or state | the function returns a namespace |

### Test files

The tests use `unittest.bqn` from [BQN-unittest](https://github.com/eNascimento178/BQN-unittest/tree/exercism), now at commit `8c9b760` with one change that is not committed there yet: it also exports `Describe`, which the test runner uses. Until it is pushed, use `bin/update-unittest --file ../BQN-unittest/unittest.bqn`, because the default gets the version without it. It is the same file as the test runner's `bin/unittest.bqn`.
As in the REXX track, every exercise has its own copy, next to the test file and listed in `files.editor`, so the CLI downloads it and the test runner gets it with the solution. A test file imports it as `"unittest.bqn"`.
`bin/test` checks that every copy is the same as the one of `hello-world`, and is in `files.editor`.
`bin/update-unittest <ref>` copies a version of BQN-unittest into every exercise (or `--file <path>` a local one), and adds it to `files.editor` where it is missing; run it after adding an exercise.
The workflow "BQN / Update unittest.bqn" (`.github/workflows/update-unittest.yml`, run by hand with a branch, tag or commit) does the same, builds CBQN, runs `bin/test` and opens a pull request.
It exports its tests as `suite ⇐ ⟨…⟩`, one namespace for each test:

```bqn
⟨assert⟩ ← •Import "unittest.bqn"
⟨Distance⟩ ← •Import "hamming.bqn"

suite ⇐ ⟨
  {
    description ⇐ "empty strands"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual "" Distance ""}
  }
  {
    description ⇐ "disallow first strand longer"
    Test ⇐ {𝕊 ·: "AATG" Distance assert._shouldFailWith_ "strands must be of equal length" "AAA"}
  }
⟩
```

Run it from the exercise's folder with `bqn unittest.bqn hamming_test.bqn`: it runs every test, prints a report and exits with 1 if one fails or gives an error.

- **Layout:** each test is between a line `  {` and a line `  }`, with exactly two spaces, and its fields have four. The test runner takes each test's `test_code` from the text between them, because BQN can't show the source of a function. The generator checks this layout for every file it writes.
- **Description:** from the canonical data, as listed in `tests.toml`. Leave out cases with `include = false`.
- **Order:** expected on the left of the check, call on the right.
- **Error cases:** `w F assert._shouldFailWith_ message x` (or without `w`) checks that the call fails with the canonical message. The example solutions raise it with `!`, and each exercise's `instructions.append.md` lists the messages.
- **Floats:** `expected tolerance assert._shouldEqualWithin F x`.
- **Random results and properties:** `1 assert.ShouldEqual <property>`, as in `dnd-character` and `simple-cipher`.
- **Long values:** a test can have more fields than `description` and `Test`, such as the boards of `game-of-life` (`cells ⇐ [ … ]`, one row per line) or `args ⇐ {…}` in `hamming`. A `Test` can also take several lines, ending with `    }`.
- **Immediate blocks:** a block with no `𝕩`, `𝕨` or `𝕊` runs at once, so `Test` has the header `𝕊 ·:`.
- **Students** get `unittest.bqn` with each exercise, so they only need CBQN.
- [x] Decide how students get `unittest.bqn`: a copy in each exercise, in `files.editor`.
- [x] Change the test runner to match: it now imports `"unittest.bqn"`, and always uses its own copy of the framework.
- **Tasks:** a test of a concept exercise has a field `task ⇐ 1`, the number of its task in `instructions.md`. The framework ignores it, and the test runner writes it as `task_id`.
- **Check:** `bin/test` checks the layout too, so it also covers the tests that the generator does not write.
- [ ] Fill in `.github/workflows/test.yml`, which is still the template: the CBQN step of `update-unittest.yml` can be reused.

The earlier format, before December 22, 2026, was one `"description" ! expected ≡ call` line for each test, stopping at the first failure. The notes below about stopping and about the runner were written for it.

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

- [x] Use [BQN-unittest](https://github.com/eNascimento178/BQN-unittest/tree/exercism) (a copy in each exercise), which the test runner uses too. The plan was:
  a small harness of about 40 lines in bqn-libs' style (bare `!`, `_fails ← {0∘𝔽⎊1}`):
  - a list of `name‿test` pairs, each run under `⎊` with `•CurrentError`;
  - print the actual value on failure (borrowed from bqn-test's "currently:");
  - a way to skip a test, and a check that a call fails;
  - `•Exit 1` if any test fails.

## Test runner (exercism/bqn-test-runner)

Written for the old `!` format. The local `bqn-test-runner` now runs BQN-unittest suites (`bin/run.sh`, `bin/run.bqn`), so several items below are done there; see its own TODO.md.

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
