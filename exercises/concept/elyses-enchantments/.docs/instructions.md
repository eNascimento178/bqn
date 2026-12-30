# Instructions

Elyse is a magician, and she practices tricks with a deck of cards.
A deck is a list of numbers. The first card of the list is on top.

## 1. Open a new deck

In a new deck, the cards are in order, and the first one is a 1.

Write the function `New_deck count`:

- `count`: the number of cards

The result is the deck.

```bqn
   New_deck 5
⟨ 1 2 3 4 5 ⟩
```

## 2. Count the cards

Before a trick, Elyse checks how many cards she has.

Write the function `Deck_size deck`:

- `deck`: the cards

The result is the number of cards.

```bqn
   Deck_size 7‿3‿9
3
```

## 3. Take cards from the top

Someone in the audience says how many cards to take.

Write the function `count Top_cards deck`:

- `count`: the number of cards, which is never more than the size of the deck
- `deck`: the cards

The result is the cards from the top of the deck, in the same order.

```bqn
   2 Top_cards 7‿3‿9
⟨ 7 3 ⟩
```

## 4. Add cards at the bottom

Write the function `deck Add_cards cards`:

- `deck`: the cards
- `cards`: the new cards

The result is the deck with the new cards at the end.

```bqn
   7‿3‿9 Add_cards 4‿4
⟨ 7 3 9 4 4 ⟩
```

## 5. Turn the deck over

Elyse turns the deck over, so the last card is now on top.

Write the function `Turn_over deck`:

- `deck`: the cards

The result is the deck in the opposite order.

```bqn
   Turn_over 7‿3‿9
⟨ 9 3 7 ⟩
```
