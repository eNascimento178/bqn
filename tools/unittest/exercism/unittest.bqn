# The unit tests of the exercises. To run them: bqn name_test.bqn
#
# A test file ends with RunTests and a list of tests. A test is a namespace with the fields
#   description   a string
#   Test          a function that makes the checks, such as: 3 assert.ShouldEqual F x
#   Throws        instead of Test: a function that has to give an error
#   ignore        optional: 1 to skip the test. Change it to 0 to run it
#   hint          optional: a string that the report shows if the test does not pass
⟨assert, RunTests⟩⇐                      # for the test files
⟨RunTest, RunSuite, Report, Ok⟩⇐         # for the tools of the track

# Text

lf ← @+10
IsString ← {1≠=𝕩 ? 0 ; ∧´2=•Type¨𝕩}
Repr ← •Repr⎊•Fmt                        # •Repr gives an error on functions and namespaces
Text ← {IsString 𝕩 ? 𝕩 ; Repr 𝕩}
Mismatch ← {what 𝕊 got: ∾⟨"expected ",what,", got ",Repr got⟩}

# Comparison

# All the atoms of a value, in a list
Atoms ← {0<≡𝕩 ? ∾⟨⟩∾Atoms¨⥊𝕩 ; ⋈𝕩}

# 1 if two atoms are equal, or two numbers differ only by rounding. Whole numbers have to be equal
Near ← {
  𝕨≡𝕩                  ? 1 ;
  ∨´1≠•Type¨𝕨‿𝕩        ? 0 ;
  (𝕨≡⌊𝕨)∧𝕩≡⌊𝕩          ? 0 ;
  ∨´∞=|𝕨‿𝕩             ? 0 ;
  (|𝕨-𝕩)≤1e¯9×𝕨⌈○|𝕩
}

# The same for any two values, with the same structure
Close ← {(0˙⚇0 𝕨) ≢ 0˙⚇0 𝕩 ? 0 ; ∧´𝕨 Near¨○Atoms 𝕩}

# A value without the arrays that only enclose another value, such as <5
Open ← {0=≡𝕩 ? 𝕩 ; 0==𝕩 ? Open ⊑𝕩 ; Open¨𝕩}

# What is probably wrong, for two values that do not match. "" if there is nothing to say
Difference ← {expected 𝕊 got:
  {
    (expected≢○≢got)∧expected≡○⥊got ? ∾⟨"same values, but the shape is ",Repr≢got,", not ",Repr≢expected⟩ ;
    expected≡○⥊got      ? "same value, but one of them is enclosed" ;
    expected≡○Atoms got ? "same values, but nested differently" ;
    expected Close got  ? "equal, except for rounding" ;
    ""
  }
}

# Checks: each gives 1, or an error that has the outcome of the test as its message

assert ← {
  # expected assert.ShouldEqual F x
  ShouldEqual ⇐ {𝕨≡𝕩 ? 1 ; "fail"‿𝕨‿𝕩 ! 0}

  # The same, but forgives rounding, and an enclosed value such as <5 for 5
  ShouldBe ⇐ {𝕨 Close○Open 𝕩 ? 1 ; "fail"‿𝕨‿𝕩 ! 0}

  # expected tolerance assert._shouldEqualWithin F x, for numbers or arrays of numbers
  _shouldEqualWithin ⇐ {
    𝕨≡○≢𝕩 ? ∧´⥊𝕗≥|𝕨-𝕩 ? 1 ; "fail"‿(((Repr 𝕨)∾" ± "∾Repr 𝕗) Mismatch 𝕩) ! 0
  }
}

# Running the tests

# 1‿result of 𝔽𝕩, or 0‿error
_try ← {F _𝕣 x: {𝕊 ·: 1‿(F x)}⎊{𝕊 ·: 0‿(•CurrentError @)} @}

# A test has a description, and either Test or Throws
IsTest ← {6≠•Type 𝕩 ? 0 ; (𝕩 •ns.Has "description") ∧ 1=+´(𝕩⊸•ns.Has)¨"test"‿"throws"}

# Test → description‿outcome‿hint. An outcome is one of
#   ⟨"pass"⟩   ⟨"ignored"⟩   "fail"‿expected‿got   "fail"‿message   "error"‿message
RunTest ← {
  𝕊 test: IsTest test ?
    throws ← test •ns.Has "throws"
    Outcome ← {𝕊 ·:
      ok‿result ← {throws ? test.Throws _try @ ; test.Test _try @}
      {
        (¬ok)∧"fail"≡⊑⎊@ result ? result ;                        # a check failed
        throws≠ok               ? ⟨"pass"⟩ ;
        ok                      ? "fail"‿("an error" Mismatch result) ;
        "error"‿(Text result)
      }
    }
    ⟨test.description, {{0≢𝕩.ignore}⎊0 test ? ⟨"ignored"⟩ ; Outcome @}, {Text 𝕩.hint}⎊"" test⟩ ;
  𝕊 other: ⟨"Not a test", "error"‿"a test is a namespace with description, and Test or Throws", ""⟩
}

# List of tests → list of results
RunSuite ← {
  1≠=𝕩 ? ⟨⟨"Suite", "error"‿"not a list of tests", ""⟩⟩ ;
  0=≠𝕩 ? ⟨⟨"Suite", "error"‿"the list has no tests", ""⟩⟩ ;
  RunTest¨𝕩
}

# The report

# Outcome → status‿lines. Gives an error if 𝕩 is not an outcome
Describe ← {
  𝕊 ⟨"pass"⟩: "pass"‿⟨⟩ ;
  𝕊 ⟨"ignored"⟩: "ignored"‿⟨⟩ ;
  𝕊 "fail"‿message: IsString message ? "fail"‿⟨message⟩ ;
  𝕊 "fail"‿expected‿got: "fail"‿⟨(Repr expected) Mismatch got, expected Difference⎊"" got⟩ ;
  𝕊 "error"‿message: IsString message ? "error"‿⟨message⟩
}

# 1 if nothing failed. Ignored tests do not count as failures
Ok ← {∧´{𝕊 description‿outcome‿hint: ∨´(⊑Describe outcome)⊸≡¨"pass"‿"ignored"}¨𝕩}

# Results → text
Report ← {𝕊 results:
  width ← 3+⌈´≠∘⊑¨results
  Word ← {(⊑"pass"‿"fail"‿"ignored"⊐<𝕩)⊑⟨"OK","Fail","Ignored","Error"⟩}
  blocks ← {𝕊 description‿outcome‿hint:
    status‿lines ← Describe outcome
    shown ← (0<≠¨)⊸/ lines ∾ {(0<≠lines)∧0<≠hint ? ⟨"hint: "∾hint⟩ ; ⟨⟩}
    ∾⟨description,' '∾(width-≠description)⥊'.'," ",Word status,lf,∾⟨""⟩∾{∾⟨"  ",𝕩,lf⟩}¨shown⟩
  }¨results
  statuses ← {𝕊 description‿outcome‿hint: ⊑Describe outcome}¨results
  Count ← {(•Fmt +´𝕩⊸≡¨statuses)∾" "∾𝕩}
  ∾blocks∾⟨Count "pass",", ",Count "fail",", ",Count "error",", ",Count "ignored",lf⟩
}

# The last line of a test file. Shows the report and exits, with 1 if a test fails
RunTests ← {𝕊 suite:
  results ← RunSuite suite
  •Out Report results
  •Exit ¬Ok results
}
