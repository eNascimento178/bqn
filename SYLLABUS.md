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
```

## Concepts

This is one order that respects all the arrows.
Only the direct connections are listed: a concept also needs everything before the ones that it names.

| # | Concept | Needs | Because | Leads to |
|---|---|---|---|---|
| 1 | [Basics](concepts/basics/about.md) | – | the start | Arrays |
| 2 | [Arrays](concepts/arrays/about.md) | Basics | calling functions from right to left | Numbers, Characters and strings |
| 3 | [Numbers](concepts/numbers/about.md) | Arrays | arithmetic works on whole lists | Folds and scans |
| 4 | [Characters and strings](concepts/characters/about.md) | Arrays | a string is a list of characters | Mapping, Selection |
| 5 | [Folds and scans](concepts/folds/about.md) | Numbers | the examples fold `+`, `×` and `⌈` over lists | Booleans, Blocks |
| 6 | [Booleans](concepts/booleans/about.md) | Folds and scans | counting, "all" and "any" are folds over the results of a comparison | Selection, Conditionals |
| 7 | [Blocks](concepts/blocks/about.md) | Folds and scans | the examples combine several steps, such as an average with `+´` | Mapping, Conditionals, Errors |
| 8 | [Mapping](concepts/mapping/about.md) | Blocks<br>Characters and strings | `¨` can apply a block to every element<br>the examples use lists of strings | Grouping, Cells and windows |
| 9 | [Selection](concepts/selection/about.md) | Booleans<br>Characters and strings | `/` keeps the elements where a condition is 1<br>the examples select from strings | Searching, Errors, Trains |
| 10 | [Conditionals](concepts/conditionals/about.md) | Blocks<br>Booleans | a predicate with `?` is part of a block<br>conditions are 1 and 0 | – |
| 11 | [Searching](concepts/searching/about.md) | Selection | the positions that `⊐` finds are used with `⊏` | Grouping |
| 12 | [Errors](concepts/errors/about.md) | Blocks<br>Selection | a check is the first statement of a block<br>the examples show how `⊑` fails | – |
| 13 | [Trains](concepts/trains/about.md) | Selection | the examples combine `⊑` with sorting and folds | – |
| 14 | [Grouping](concepts/grouping/about.md) | Searching<br>Mapping | `⊐` gives the groups<br>`¨` works on each group | – |
| 15 | [Cells and windows](concepts/cells/about.md) | Mapping | `˘` is to the rows of a table what `¨` is to elements | – |

## Practice exercises

Each exercise is listed under the last concept that its example solution needs, so it can be solved after that one, together with the others in the last column.

| After | Exercise | Difficulty | Also needs |
|---|---|---|---|
| Characters and strings | [Reverse String](exercises/practice/reverse-string) | 1 | – |
| Folds and scans | [Difference of Squares](exercises/practice/difference-of-squares) | 1 | – |
| Folds and scans | [Armstrong Numbers](exercises/practice/armstrong-numbers) | 3 | Characters and strings |
| Booleans | [Leap](exercises/practice/leap) | 1 | – |
| Booleans | [Hamming](exercises/practice/hamming) | 2 | Characters and strings |
| Booleans | [Darts](exercises/practice/darts) | 2 | – |
| Blocks | [Two-Fer](exercises/practice/two-fer) | 1 | Characters and strings |
| Selection | [Raindrops](exercises/practice/raindrops) | 2 | – |
| Conditionals | [Luhn](exercises/practice/luhn) | 4 | Selection |
| Searching | [RNA Transcription](exercises/practice/rna-transcription) | 1 | – |
| Searching | [Pangram](exercises/practice/pangram) | 2 | – |
| Searching | [Isogram](exercises/practice/isogram) | 2 | – |
| Searching | [Scrabble Score](exercises/practice/scrabble-score) | 3 | – |
| Errors | [Grains](exercises/practice/grains) | 2 | – |
| Errors | [Collatz Conjecture](exercises/practice/collatz-conjecture) | 3 | Conditionals |
| Trains | [Triangle](exercises/practice/triangle) | 2 | – |
| Trains | [Pascal's Triangle](exercises/practice/pascals-triangle) | 4 | Conditionals |
| Grouping | [Spiral Matrix](exercises/practice/spiral-matrix) | 5 | – |
| Grouping | [Run-Length Encoding](exercises/practice/run-length-encoding) | 5 | Conditionals |
| Cells and windows | [Nucleotide Count](exercises/practice/nucleotide-count) | 2 | Errors |
| Cells and windows | [Conway's Game of Life](exercises/practice/game-of-life) | 5 | Booleans |

## In `config.json`

The `concepts` are in the order of the table.
Exercism reads the connections from the `prerequisites` of concept exercises.
This track has none yet, so for now they are only here: when a concept exercise is written, the "Needs" column gives its prerequisites.
