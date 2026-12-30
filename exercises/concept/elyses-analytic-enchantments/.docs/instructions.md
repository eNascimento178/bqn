# Instructions

Elyse, the magician, wants to choose cards from her deck quickly.
A deck is a list of numbers, and positions start at 0.

## 1. Show one card

Someone in the audience names a position, and Elyse shows the card.

Write the function `position Card_at deck`:

- `position`: the position of the card
- `deck`: the cards

The result is the card.

```bqn
   1 Card_at 7‿3‿9
3
```

## 2. Show several cards

Write the function `positions Cards_at deck`:

- `positions`: a list of positions
- `deck`: the cards

The result is a list with the cards.

```bqn
   2‿0 Cards_at 7‿3‿9
⟨ 9 7 ⟩
```

## 3. Choose the high cards

Write the function `limit Cards_above deck`:

- `limit`: a number
- `deck`: the cards

The result is the cards that are higher than the limit, in the same order.

```bqn
   5 Cards_above 7‿3‿9‿5
⟨ 7 9 ⟩
```

## 4. Find where a card is

Write the function `card Positions_of deck`:

- `card`: the card
- `deck`: the cards

The result is all the positions of the card.

```bqn
   3 Positions_of 3‿1‿3‿2
⟨ 0 2 ⟩
```
