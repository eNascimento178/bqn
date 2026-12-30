# Instructions

Elyse teaches you some of her tricks.
In these tricks, some cards of the deck change while nobody is looking, and the others stay the same.
A deck is a list of numbers, and positions start at 0. The first card is on top.

## 1. Raise the top card

Write the function `amount Raise_top deck`:

- `amount`: how much is added to the card
- `deck`: the cards

The result is the deck, where the top card is higher.

```bqn
   1 Raise_top 7‿3‿9
⟨ 8 3 9 ⟩
```

## 2. Turn some cards over

Write the function `count Flip_top deck`:

- `count`: the number of cards
- `deck`: the cards

The result is the deck, where this many cards from the top are in the opposite order.

```bqn
   2 Flip_top 1‿2‿3‿4
⟨ 2 1 3 4 ⟩
```

## 3. Double the low cards

Write the function `limit Double_low deck`:

- `limit`: a number
- `deck`: the cards

The result is the deck, where each card that is lower than the limit is worth twice as much.

```bqn
   5 Double_low 7‿3‿9‿2
⟨ 7 6 9 4 ⟩
```

## 4. Hide some cards

A hidden card is a `0`.

Write the function `positions Hide_cards deck`:

- `positions`: the positions of the cards
- `deck`: the cards

The result is the deck, where the cards at these positions are hidden.

```bqn
   0‿2 Hide_cards 7‿3‿9
⟨ 0 3 0 ⟩
```
