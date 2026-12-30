# Instructions

In a game, a player collects things and puts them into bags.
The bags have the numbers 0, 1, 2 and so on.

## 1. Pack the bags

A thing with the bag number `¯1` stays on the ground.

Write the function `bags Pack items`:

- `bags`: the number of the bag of each thing
- `items`: a list with the names of the things

The result is a list with the things of each bag.

```bqn
   0‿1‿0 Pack "wood"‿"rope"‿"coal"
⟨ ⟨ "wood" "coal" ⟩ ⟨ "rope" ⟩ ⟩
```

## 2. Weigh the bags

Write the function `bags Bag_weights weights`:

- `bags`: the number of the bag of each thing
- `weights`: the weight of each thing

The result is the total weight of each bag.

```bqn
   0‿1‿0 Bag_weights 5‿4‿2
⟨ 7 4 ⟩
```

## 3. Count the things

Write the function `Count_items items`:

- `items`: a list with the names of the things

The result is how many there are of each thing, in the order in which they first appear.

```bqn
   Count_items "wood"‿"coal"‿"wood"
⟨ 2 1 ⟩
```

## 4. Find the things

The player wants to know where each thing is in the list. Positions start at 0.

Write the function `Item_positions items`:

- `items`: a list with the names of the things

The result is for each thing, the list of its positions, in the order in which the things first appear.

```bqn
   Item_positions "wood"‿"coal"‿"wood"
⟨ ⟨ 0 2 ⟩ ⟨ 1 ⟩ ⟩
```
