# Syllabus of the BQN track

The order in which the concepts can be learned, and how they depend on each other.
An arrow goes from a concept to the ones that need it.

```mermaid
flowchart TD
  basics["Basics"]
  arrays["Arrays"]
  numbers["Numbers"]
  characters["Characters and strings"]
  folds["Folds and scans"]
  booleans["Booleans"]
  blocks["Blocks"]
  mapping["Mapping"]
  selection["Selection"]
  conditionals["Conditionals"]
  searching["Searching"]
  errors["Errors"]
  trains["Trains"]
  grouping["Grouping"]
  cells["Cells and windows"]
  under["Under"]
  sorting["Sorting"]
  sets["Sets"]
  bases["Number bases"]
  formatting["Formatting and parsing"]
  random["Random numbers"]
  recursion["Recursion"]
  loops["Loops"]
  modifiers["Modifiers"]
  text["Text"]
  tables["Tables"]
  basics --> arrays
  arrays --> numbers
  arrays --> characters
  numbers --> folds
  folds --> booleans
  folds --> blocks
  blocks --> mapping
  characters --> mapping
  booleans --> selection
  characters --> selection
  blocks --> conditionals
  booleans --> conditionals
  selection --> searching
  blocks --> errors
  selection --> errors
  selection --> trains
  searching --> grouping
  mapping --> grouping
  mapping --> cells
  selection --> under
  mapping --> under
  selection --> sorting
  mapping --> sorting
  searching --> sets
  conditionals --> bases
  mapping --> bases
  selection --> bases
  mapping --> formatting
  searching --> formatting
  mapping --> random
  searching --> random
  conditionals --> recursion
  mapping --> recursion
  conditionals --> loops
  searching --> loops
  trains --> modifiers
  mapping --> modifiers
  grouping --> text
  formatting --> text
  under --> text
  cells --> tables
  selection --> tables
```

## Concepts

Each concept has its own concept exercise.
This is one order that respects all the arrows.
Only the direct connections are listed: a concept also needs everything before the ones that it names.

| # | Concept | Exercise | Needs | Because | Leads to |
|---|---|---|---|---|---|
| 1 | [Basics](concepts/basics/about.md) | [Lasagna](exercises/concept/lasagna) | – | the start | Arrays |
| 2 | [Arrays](concepts/arrays/about.md) | [Elyse's Enchantments](exercises/concept/elyses-enchantments) | Basics | calling functions from right to left | Numbers, Characters and strings |
| 3 | [Numbers](concepts/numbers/about.md) | [Currency Exchange](exercises/concept/currency-exchange) | Arrays | arithmetic works on whole lists | Folds and scans |
| 4 | [Characters and strings](concepts/characters/about.md) | [Log Levels](exercises/concept/log-levels) | Arrays | a string is a list of characters | Mapping, Selection |
| 5 | [Folds and scans](concepts/folds/about.md) | [Bird Watcher](exercises/concept/bird-watcher) | Numbers | the examples fold `+`, `×` and `⌈` over lists | Booleans, Blocks |
| 6 | [Booleans](concepts/booleans/about.md) | [Annalyn's Infiltration](exercises/concept/annalyns-infiltration) | Folds and scans | counting, "all" and "any" are folds over the results of a comparison | Selection, Conditionals |
| 7 | [Blocks](concepts/blocks/about.md) | [Freelancer Rates](exercises/concept/freelancer-rates) | Folds and scans | the examples combine several steps, such as an average with `+´` | Mapping, Conditionals, Errors |
| 8 | [Mapping](concepts/mapping/about.md) | [Little Sister's Vocabulary](exercises/concept/little-sisters-vocab) | Blocks<br>Characters and strings | `¨` can apply a block to every element<br>the examples use lists of strings | Grouping, Cells and windows, Under, Sorting, Number bases, Formatting and parsing, Random numbers, Recursion, Modifiers |
| 9 | [Selection](concepts/selection/about.md) | [Elyse's Analytic Enchantments](exercises/concept/elyses-analytic-enchantments) | Booleans<br>Characters and strings | `/` keeps the elements where a condition is 1<br>the examples select from strings | Searching, Errors, Trains, Under, Sorting, Number bases, Tables |
| 10 | [Conditionals](concepts/conditionals/about.md) | [Cars, Assemble!](exercises/concept/cars-assemble) | Blocks<br>Booleans | a predicate with `?` is part of a block<br>conditions are 1 and 0 | Number bases, Recursion, Loops |
| 11 | [Searching](concepts/searching/about.md) | [Library Shelf](exercises/concept/library-shelf) | Selection | the positions that `⊐` finds are used with `⊏` | Grouping, Sets, Formatting and parsing, Random numbers, Loops |
| 12 | [Errors](concepts/errors/about.md) | [Factory Sensors](exercises/concept/factory-sensors) | Blocks<br>Selection | a check is the first statement of a block<br>the examples show how `⊑` fails | – |
| 13 | [Trains](concepts/trains/about.md) | [Kitchen Calculator](exercises/concept/kitchen-calculator) | Selection | the examples combine `⊑` with sorting and folds | Modifiers |
| 14 | [Grouping](concepts/grouping/about.md) | [Inventory Management](exercises/concept/inventory-management) | Searching<br>Mapping | `⊐` gives the groups<br>`¨` works on each group | Text |
| 15 | [Cells and windows](concepts/cells/about.md) | [Weekly Sales](exercises/concept/weekly-sales) | Mapping | `˘` is to the rows of a table what `¨` is to elements | Tables |
| 16 | [Under](concepts/under/about.md) | [Magician in Training](exercises/concept/magician-in-training) | Selection<br>Mapping | `⌾(mask⊸/)` changes the elements that `/` selects<br>`¨` with a constant replaces each of them | Text |
| 17 | [Sorting](concepts/sorting/about.md) | [Marathon Results](exercises/concept/marathon-results) | Selection<br>Mapping | a grade is used with `⊏`<br>keys are computed with `¨` | – |
| 18 | [Sets](concepts/sets/about.md) | [Ozan's Playlist](exercises/concept/ozans-playlist) | Searching | `∊` and `⍷` are the search functions, used on whole sets | – |
| 19 | [Number bases](concepts/bases/about.md) | [Control Panel](exercises/concept/control-panel) | Conditionals<br>Mapping<br>Selection | digits of any length come from a recursion with `?`<br>`÷⌜` gives every subset<br>bits select with `/` | – |
| 20 | [Formatting and parsing](concepts/formatting/about.md) | [Party Robot](exercises/concept/party-robot) | Mapping<br>Searching | `•ParseFloat¨` reads many numbers<br>`∊` checks the characters before parsing | Text |
| 21 | [Random numbers](concepts/random/about.md) | [Captain's Log](exercises/concept/captains-log) | Mapping<br>Searching | `Roll¨` calls a function once for each element<br>the results are checked with `∊` and `⍷` | – |
| 22 | [Recursion](concepts/recursion/about.md) | [Piper's Pie](exercises/concept/pipers-pie) | Conditionals<br>Mapping | a predicate or a case header ends the recursion<br>a function calls itself on each branch with `¨` | – |
| 23 | [Loops](concepts/loops/about.md) | [Bacteria Growth](exercises/concept/bacteria-growth) | Conditionals<br>Searching | `⍟` with a condition repeats until nothing changes<br>a search keeps the states that are not `∊` the ones seen | – |
| 24 | [Modifiers](concepts/modifiers/about.md) | [Coordinate Transformation](exercises/concept/coordinate-transformation) | Trains<br>Mapping | `⊸` and `⟜` combine functions as hooks do<br>a modifier applies its operand with `¨` | – |
| 25 | [Text](concepts/text/about.md) | [High School Sweetheart](exercises/concept/high-school-sweetheart) | Grouping<br>Formatting and parsing<br>Under | `⊔` splits text into words<br>numbers in text come from `•Fmt`<br>`⌾⊑` makes a capital letter | – |
| 26 | [Tables](concepts/tables/about.md) | [Theater Seats](exercises/concept/theater-seats) | Cells and windows<br>Selection | `<˘` splits a table into rows<br>`/` keeps the positions where a condition holds | – |

## Practice exercises

Each exercise is listed under the last concept that its example solution needs, so it can be solved after that one, together with the others in the last two columns.
"Practises" is the `practices` list of the exercise in `config.json`: one to three concepts that its example solution is mostly about, with at most 10 exercises for each concept.
"Also needs" has the other concepts that the solution uses and that don't come before the one in the first column.

| After | Exercise | Difficulty | Practises | Also needs |
|---|---|---|---|---|
| Basics | [Hello World](exercises/practice/hello-world) | 1 | Basics | – |
| Characters and strings | [Micro Blog](exercises/practice/micro-blog) | 1 | Arrays | – |
| Characters and strings | [Reverse String](exercises/practice/reverse-string) | 1 | Arrays | – |
| Folds and scans | [Difference of Squares](exercises/practice/difference-of-squares) | 1 | Folds and scans | – |
| Folds and scans | [ISBN Verifier](exercises/practice/isbn-verifier) | 3 | Characters and strings | – |
| Folds and scans | [Knapsack](exercises/practice/knapsack) | 5 | Folds and scans, Arrays | – |
| Booleans | [Leap](exercises/practice/leap) | 1 | Numbers, Booleans | – |
| Booleans | [Darts](exercises/practice/darts) | 2 | Booleans | – |
| Booleans | [Hamming](exercises/practice/hamming) | 2 | Booleans, Folds and scans | Characters and strings |
| Blocks | [Two-Fer](exercises/practice/two-fer) | 1 | Characters and strings, Blocks | – |
| Blocks | [Flatten Array](exercises/practice/flatten-array) | 3 | Blocks, Arrays | – |
| Blocks | [Rational Numbers](exercises/practice/rational-numbers) | 4 | Numbers, Blocks | – |
| Selection | [Pythagorean Triplet](exercises/practice/pythagorean-triplet) | 4 | Selection, Mapping | – |
| Conditionals | [Binary Search](exercises/practice/binary-search) | 3 | Blocks, Conditionals | – |
| Conditionals | [Matching Brackets](exercises/practice/matching-brackets) | 3 | Folds and scans, Conditionals | – |
| Conditionals | [Luhn](exercises/practice/luhn) | 4 | Conditionals | Selection |
| Conditionals | [Robot Simulator](exercises/practice/robot-simulator) | 4 | Folds and scans | – |
| Conditionals | [Change](exercises/practice/change) | 5 | Conditionals, Blocks | – |
| Searching | [RNA Transcription](exercises/practice/rna-transcription) | 1 | Searching | – |
| Searching | [Resistor Color](exercises/practice/resistor-color) | 1 | Searching | – |
| Searching | [Acronym](exercises/practice/acronym) | 2 | Booleans, Characters and strings | – |
| Searching | [Pangram](exercises/practice/pangram) | 2 | Searching | – |
| Searching | [Resistor Color Trio](exercises/practice/resistor-color-trio) | 2 | Searching, Numbers | – |
| Searching | [Kindergarten Garden](exercises/practice/kindergarten-garden) | 3 | Searching, Selection | – |
| Searching | [Scrabble Score](exercises/practice/scrabble-score) | 3 | Searching, Selection | – |
| Errors | [Grains](exercises/practice/grains) | 2 | Numbers, Errors | – |
| Errors | [Space Age](exercises/practice/space-age) | 2 | Numbers, Errors | – |
| Errors | [Collatz Conjecture](exercises/practice/collatz-conjecture) | 3 | Conditionals, Errors | – |
| Errors | [Phone Number](exercises/practice/phone-number) | 3 | Errors | – |
| Errors | [Queen Attack](exercises/practice/queen-attack) | 3 | Errors, Booleans | – |
| Errors | [Bowling](exercises/practice/bowling) | 6 | Conditionals, Blocks | – |
| Trains | [Triangle](exercises/practice/triangle) | 2 | Trains | – |
| Trains | [Pascal's Triangle](exercises/practice/pascals-triangle) | 4 | Trains | Conditionals |
| Grouping | [Yacht](exercises/practice/yacht) | 4 | Conditionals | – |
| Grouping | [Spiral Matrix](exercises/practice/spiral-matrix) | 5 | Folds and scans, Grouping | – |
| Cells and windows | [Nucleotide Count](exercises/practice/nucleotide-count) | 2 | Cells and windows, Errors | – |
| Cells and windows | [Largest Series Product](exercises/practice/largest-series-product) | 3 | Cells and windows, Errors | – |
| Cells and windows | [Series](exercises/practice/series) | 3 | Cells and windows, Errors | – |
| Cells and windows | [Flower Field](exercises/practice/flower-field) | 4 | Cells and windows | – |
| Cells and windows | [Conway's Game of Life](exercises/practice/game-of-life) | 5 | Cells and windows | Booleans |
| Cells and windows | [State of Tic-Tac-Toe](exercises/practice/state-of-tic-tac-toe) | 5 | Booleans, Cells and windows | Errors |
| Under | [Rotational Cipher](exercises/practice/rotational-cipher) | 2 | Characters and strings, Under | – |
| Under | [Atbash Cipher](exercises/practice/atbash-cipher) | 3 | Characters and strings, Under | Grouping |
| Under | [Bob](exercises/practice/bob) | 3 | Conditionals, Characters and strings | – |
| Under | [Hangman](exercises/practice/hangman) | 4 | Folds and scans, Under | Conditionals |
| Sorting | [High Scores](exercises/practice/high-scores) | 1 | Sorting, Folds and scans | Grouping |
| Sorting | [ETL](exercises/practice/etl) | 2 | Mapping, Sorting | – |
| Sorting | [Anagram](exercises/practice/anagram) | 3 | Sorting, Mapping | Grouping |
| Sorting | [Rail Fence Cipher](exercises/practice/rail-fence-cipher) | 4 | Sorting | Grouping |
| Sorting | [Book Store](exercises/practice/book-store) | 5 | Sorting | Grouping |
| Sorting | [Poker](exercises/practice/poker) | 7 | Sorting, Trains | Grouping |
| Sets | [Isogram](exercises/practice/isogram) | 2 | Searching, Selection, Sets | – |
| Sets | [Sum of Multiples](exercises/practice/sum-of-multiples) | 2 | Sets, Numbers | – |
| Sets | [Custom Set](exercises/practice/custom-set) | 3 | Sets, Trains | – |
| Sets | [Grade School](exercises/practice/grade-school) | 3 | Sets, Sorting | Grouping |
| Sets | [Perfect Numbers](exercises/practice/perfect-numbers) | 3 | Numbers, Sets | – |
| Sets | [Sublist](exercises/practice/sublist) | 3 | Sets, Conditionals | – |
| Sets | [Word Count](exercises/practice/word-count) | 4 | Grouping, Sets | Under |
| Sets | [Zebra Puzzle](exercises/practice/zebra-puzzle) | 7 | Mapping, Sets | – |
| Number bases | [Eliud's Eggs](exercises/practice/eliuds-eggs) | 1 | Number bases | – |
| Number bases | [Resistor Color Duo](exercises/practice/resistor-color-duo) | 1 | Searching, Number bases | – |
| Number bases | [Allergies](exercises/practice/allergies) | 3 | Number bases, Selection | – |
| Number bases | [Secret Handshake](exercises/practice/secret-handshake) | 3 | Number bases, Selection | – |
| Number bases | [Intergalactic Transmission](exercises/practice/intergalactic-transmission) | 4 | Number bases, Grouping | – |
| Number bases | [Killer Sudoku Helper](exercises/practice/killer-sudoku-helper) | 4 | Number bases, Mapping | – |
| Formatting and parsing | [Line Up](exercises/practice/line-up) | 2 | Formatting and parsing | – |
| Formatting and parsing | [Raindrops](exercises/practice/raindrops) | 2 | Selection | – |
| Formatting and parsing | [Armstrong Numbers](exercises/practice/armstrong-numbers) | 3 | Folds and scans, Formatting and parsing | – |
| Formatting and parsing | [Run-Length Encoding](exercises/practice/run-length-encoding) | 5 | Grouping, Formatting and parsing | Conditionals |
| Formatting and parsing | [Forth](exercises/practice/forth) | 7 | Blocks, Conditionals | Errors |
| Random numbers | [D&D Character](exercises/practice/dnd-character) | 3 | Random numbers | – |
| Random numbers | [Baffling Birthdays](exercises/practice/baffling-birthdays) | 4 | Random numbers, Formatting and parsing, Sets | – |
| Random numbers | [Simple Cipher](exercises/practice/simple-cipher) | 4 | Random numbers, Characters and strings | – |
| Recursion | [Protein Translation](exercises/practice/protein-translation) | 3 | Errors, Recursion | Searching |
| Recursion | [Roman Numerals](exercises/practice/roman-numerals) | 3 | Recursion | Searching |
| Recursion | [All Your Base](exercises/practice/all-your-base) | 4 | Number bases, Recursion | Errors |
| Recursion | [Binary Search Tree](exercises/practice/binary-search-tree) | 4 | Recursion, Blocks | – |
| Recursion | [Variable Length Quantity](exercises/practice/variable-length-quantity) | 5 | Number bases, Recursion | Grouping |
| Recursion | [Dominoes](exercises/practice/dominoes) | 6 | Recursion | – |
| Recursion | [Satellite](exercises/practice/satellite) | 6 | Recursion | Searching |
| Recursion | [POV](exercises/practice/pov) | 7 | Recursion, Errors | – |
| Loops | [Square Root](exercises/practice/square-root) | 2 | Loops, Numbers | – |
| Loops | [Nth Prime](exercises/practice/nth-prime) | 3 | Loops, Booleans | Under |
| Loops | [Prime Factors](exercises/practice/prime-factors) | 3 | Loops, Numbers | – |
| Loops | [Sieve](exercises/practice/sieve) | 3 | Loops, Under | – |
| Loops | [Camicia](exercises/practice/camicia) | 6 | Loops | Under |
| Loops | [Connect](exercises/practice/connect) | 6 | Cells and windows, Loops | – |
| Loops | [Palindrome Products](exercises/practice/palindrome-products) | 6 | Formatting and parsing, Loops | – |
| Loops | [Prism](exercises/practice/prism) | 6 | Loops | – |
| Loops | [Two Bucket](exercises/practice/two-bucket) | 6 | Loops, Sets | – |
| Loops | [Alphametics](exercises/practice/alphametics) | 8 | Recursion | Under |
| Modifiers | [Clock](exercises/practice/clock) | 3 | Numbers, Modifiers | – |
| Modifiers | [Strain](exercises/practice/strain) | 3 | Modifiers, Selection | – |
| Modifiers | [Affine Cipher](exercises/practice/affine-cipher) | 4 | Under, Modifiers | – |
| Modifiers | [Complex Numbers](exercises/practice/complex-numbers) | 4 | Trains, Modifiers | – |
| Modifiers | [List Ops](exercises/practice/list-ops) | 4 | Modifiers, Recursion | – |
| Text | [Proverb](exercises/practice/proverb) | 2 | Cells and windows, Text | – |
| Text | [Bottle Song](exercises/practice/bottle-song) | 3 | Text | – |
| Text | [House](exercises/practice/house) | 3 | Text, Arrays | – |
| Text | [Twelve Days](exercises/practice/twelve-days) | 3 | Text, Under | – |
| Text | [Food Chain](exercises/practice/food-chain) | 4 | Text | Conditionals |
| Text | [Pig Latin](exercises/practice/pig-latin) | 4 | Text | – |
| Text | [Say](exercises/practice/say) | 5 | Text, Number bases | – |
| Text | [Tournament](exercises/practice/tournament) | 5 | Formatting and parsing, Sorting, Text | – |
| Text | [Wordy](exercises/practice/wordy) | 5 | Text, Formatting and parsing | Errors |
| Tables | [Diamond](exercises/practice/diamond) | 3 | Mapping, Tables | – |
| Tables | [Matrix](exercises/practice/matrix) | 3 | Tables, Formatting and parsing | – |
| Tables | [Crypto Square](exercises/practice/crypto-square) | 4 | Tables, Text | – |
| Tables | [Saddle Points](exercises/practice/saddle-points) | 4 | Cells and windows, Tables | – |
| Tables | [OCR Numbers](exercises/practice/ocr-numbers) | 5 | Tables, Cells and windows | Searching |
| Tables | [Relative Distance](exercises/practice/relative-distance) | 5 | Booleans, Tables | Conditionals |
| Tables | [Transpose](exercises/practice/transpose) | 5 | Arrays, Tables | – |
| Tables | [Go Counting](exercises/practice/go-counting) | 6 | Tables, Loops | – |
| Tables | [Rectangles](exercises/practice/rectangles) | 6 | Tables, Mapping | – |
| Tables | [Word Search](exercises/practice/word-search) | 6 | Mapping, Tables | – |

## In `config.json`

The `concepts` and the concept exercises are in the order of the table.
The `prerequisites` of a concept exercise are the "Needs" column.
The `prerequisites` of a practice exercise are the concepts of the "After" and "Also needs" columns.
All the concept exercises have the status `wip`, so the website doesn't show them yet.
