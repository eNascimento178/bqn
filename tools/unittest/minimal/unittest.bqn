# Minimal unit tests. To run them: bqn name_test.bqn
#
# A test file ends with RunTests and a list of tests. A test is a namespace with the fields
#   description   a string
#   Test          a function that makes the checks, such as: 3 assert.ShouldEqual F x
#   ignore        optional: 1 to skip the test
# Any error in Test is a fail: a check that does not pass, or an error in the solution.
⟨assert, RunTests⟩⇐          # for the test files
⟨RunTest, Report⟩⇐           # for unittest_test.bqn

assert ← {
  ShouldEqual ⇐ {! 𝕨≡𝕩}
  # expected tolerance assert._shouldEqualWithin F x, for numbers or arrays of numbers
  _shouldEqualWithin ⇐ {! 𝕨≡○≢𝕩 ⋄ ! ∧´⥊𝕗≥|𝕨-𝕩}
}

# Test → description‿status, where status is "pass", "fail" or "ignored"
RunTest ← {𝕊 test:
  Status ← {𝕊 ·: test.Test @ ⋄ "pass"}⎊"fail"
  ⟨test.description, {{0≢𝕩.ignore}⎊0 test ? "ignored" ; Status @}⟩
}

# Results → text: one line for each test, and the totals
Report ← {𝕊 results:
  lf ← @+10
  width ← 3+⌈´≠∘⊑¨results
  lines ← {𝕊 description‿status: ∾⟨description,' '∾(width-≠description)⥊'.'," ",status,lf⟩}¨results
  Count ← {(•Fmt +´𝕩⊸≡¨1⊸⊑¨results)∾" "∾𝕩}
  ∾lines∾⟨Count "pass",", ",Count "fail",", ",Count "ignored",lf⟩
}

# Shows the report and exits, with 1 if a test fails
RunTests ← {𝕊 suite:
  results ← RunTest¨suite
  •Out Report results
  •Exit ∨´{"fail"≡1⊑𝕩}¨results
}
