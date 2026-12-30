# Runs test files: bqn tools/unittest/run.bqn [--all] file...
# --all also runs the ignored tests. Exits with 1 if a test fails.
⟨RunFile, Report, Ok⟩ ← •Import "unittest.bqn"

all ← ∨´"--all"⊸≡¨•args
files ← (¬"--all"⊸≡¨)⊸/•args
"usage: bqn run.bqn [--all] file..." ! 0<≠files

oks ← {𝕊 file:
  results ← all RunFile file
  •Out "Test: "∾file
  •Out Report results
  Ok results
}¨files
•Exit ¬∧´oks
