# Instructions

Ozan has a playlist with too many duplicates, and a friend sends him another one.
Each track has a number, and a playlist is a list of these numbers.

## 1. Remove the duplicates

Write the function `Remove_duplicates playlist`:

- `playlist`: Ozan's tracks

The result is each track once, in the order in which the tracks first appear.

```bqn
   Remove_duplicates 4‿7‿4‿1‿7
⟨ 4 7 1 ⟩
```

## 2. Join two playlists

Write the function `playlist Add_tracks other`:

- `playlist`: Ozan's tracks
- `other`: the tracks of the other playlist

The result is the tracks of both playlists, each of them once.

```bqn
   1‿2 Add_tracks 2‿3
⟨ 1 2 3 ⟩
```

## 3. Find the common tracks

Write the function `playlist Common_tracks other`:

- `playlist`: Ozan's tracks
- `other`: the tracks of the other playlist

The result is Ozan's tracks that are also in the other playlist, in the same order.

```bqn
   1‿2‿3‿4 Common_tracks 4‿5‿2
⟨ 2 4 ⟩
```

## 4. Find the special tracks

Write the function `playlist Special_tracks other`:

- `playlist`: Ozan's tracks
- `other`: the tracks of the other playlist

The result is Ozan's tracks that are not in the other playlist, in the same order.

```bqn
   1‿2‿3‿4 Special_tracks 4‿5‿2
⟨ 1 3 ⟩
```

## 5. Compare two playlists

The order of the tracks and the duplicates are not important.

Write the function `playlist Same_tracks other`:

- `playlist`: Ozan's tracks
- `other`: the tracks of the other playlist

The result says whether both playlists have the same tracks (`1` or `0`).

```bqn
   1‿2‿2‿3 Same_tracks 3‿1‿2
1
```
