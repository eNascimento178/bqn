# Instructions

You help in a library, where people always ask for books.
A shelf is a list with the titles of the books.

## 1. Check which books are there

Write the function `shelf Has_books wanted`:

- `shelf`: the titles on the shelf
- `wanted`: the titles that someone wants

The result is for each wanted title, whether it is on the shelf (`1` or `0`).

```bqn
   "Emma"‿"Dracula"‿"Ulysses" Has_books "Dracula"‿"Walden"
⟨ 1 0 ⟩
```

## 2. Find the positions

The first book of the shelf is at position 0.

Write the function `shelf Positions wanted`:

- `shelf`: the titles on the shelf
- `wanted`: the titles that someone wants

The result is the position of each wanted title. For a missing one, it is the number of books on the shelf.

```bqn
   "Emma"‿"Dracula"‿"Ulysses" Positions "Ulysses"‿"Emma"
⟨ 2 0 ⟩
```

## 3. Find what is missing

Write the function `shelf Missing_books wanted`:

- `shelf`: the titles on the shelf
- `wanted`: the titles that someone wants

The result is the wanted titles that are not on the shelf.

```bqn
   "Emma"‿"Dracula" Missing_books "Ulysses"‿"Emma"‿"Walden"
⟨ "Ulysses" "Walden" ⟩
```

## 4. Find the rooms

The catalog of the library has two lists: the titles, and the number of the room of each title.

Write the function `titles‿rooms Find_rooms wanted`:

- `titles‿rooms`: the two lists of the catalog
- `wanted`: the titles that someone wants, and all of them are in the catalog

The result is the room of each wanted title.

```bqn
   ⟨"Emma"‿"Dracula"‿"Ulysses", 2‿7‿4⟩ Find_rooms "Ulysses"‿"Emma"
⟨ 4 2 ⟩
```
