# Instructions append

## Arguments and result

BQN values can't change, so there is no school object.
Each function takes the list of students added, in order, as a list of `name‿grade` pairs such as `⟨"Aimee", 2⟩`.

- `Add` returns, for each student, `1` if the student could be added and `0` if not.
- `Roster` returns the names of all the students that could be added, sorted by grade and then by name.
- `Grade` takes the students as `𝕨` and a grade as `𝕩`, and returns the names in that grade, sorted.
