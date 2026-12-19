# Unit test framework, inspired by J's general/unittest. See README.md.
#
# A suite is a list of tests. A test is a namespace with the fields
#   description   a string
#   Test          a function that makes the checks, such as assert.ShouldEqual; its argument is not used
#   Throws        instead of Test: a function that has to give an error
#   ignore        optional: 1 to skip the test
⟨assert, RunTests⟩⇐                      # for the test files
⟨RunFile, RunSuite, Report, Ok⟩⇐         # for run.bqn

# The outcome of a test is one of these, or "fail"‿message, from Miss. Describe refuses anything else
pass    ← ⟨"pass"⟩
ignored ← ⟨"ignored"⟩
Fail    ← {expected 𝕊 got: "fail"‿expected‿got}
Error   ← {𝕊 message: "error"‿message}

# A value as a string. •Repr gives an error on functions and namespaces
Repr ← •Repr⎊•Fmt

IsString ← {1≠=𝕩 ? 0 ; ∧´2=•Type¨𝕩}

lf ← @+10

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
Hint ← {expected 𝕊 got:
  {
    (expected≢○≢got)∧expected≡○⥊got ? ∾⟨"same values, but the shape is ",Repr≢got,", not ",Repr≢expected⟩ ;
    expected≡○⥊got    ? "same value, but one of them is enclosed" ;
    expected≡○Atoms got ? "same values, but nested differently" ;
    expected Close got ? "equal, except for rounding" ;
    ""
  }
}

# Outcome → status‿message, where status is "pass", "fail", "error" or "ignored"
Describe ← {
  𝕊 ⟨"pass"⟩: "pass"‿"" ;
  𝕊 ⟨"ignored"⟩: "ignored"‿"" ;
  𝕊 "fail"‿message: IsString message ? "fail"‿message ;
  𝕊 "fail"‿expected‿got: 
    hint ← expected Hint⎊"" got
    "fail"‿(∾⟨"expected ",Repr expected,", got ",Repr got,{0=≠hint ? "" ; ∾⟨lf,"  ",hint⟩}⟩) ;
  𝕊 "error"‿message: IsString message ? "error"‿message
}

# Throws the outcome of a check that failed: what was expected, as text, and what was obtained
Miss ← {what 𝕊 got: "fail"‿(∾⟨"expected ",what,", got ",Repr got⟩) ! 0}

# 1 if an error was thrown by a check: only a check throws a list with "fail"
FromCheck ← {"fail"≡⊑⎊@ 𝕩}

# 𝕨 Compare _holds 𝕩: the result of a comparison, which has to be 1 or 0
_holds ← {
  result ← ⊑⍟(0==) 𝕨 𝔽 𝕩                  # ∊ gives a 1 or 0 that is enclosed
  "the function of _should has to give 1 or 0" ! ∨´(<result)≡¨1‿0
  result
}

# A comparison as text: "3 > 5", or "F 5" with one argument
_asText ← {
  F _𝕣 x: (•Fmt f)∾" "∾Repr x ;
  w F _𝕣 x: ∾⟨Repr w," ",•Fmt f," ",Repr x⟩
}

# The checks. Each gives 1, or throws the outcome of the test.
# In the first group the expected value is on the left. The others read as a sentence: (F x) ShouldContain 3
assert ← {
  ShouldEqual    ⇐ {𝕨≡𝕩 ? 1 ; (𝕨 Fail 𝕩) ! 0}
  ShouldBe       ⇐ {𝕨 Close○Open 𝕩 ? 1 ; (𝕨 Fail 𝕩) ! 0}     # ShouldEqual, but forgives rounding and <5 for 5
  ShouldNotEqual ⇐ {𝕨≢𝕩 ? 1 ; ("anything but "∾Repr 𝕨) Miss 𝕩}
  ShouldBeTrue   ⇐ {1 ShouldEqual 𝕩}
  ShouldBeFalse  ⇐ {0 ShouldEqual 𝕩}
  # expected tolerance _shouldEqualWithin got: numbers, or arrays of numbers with the same shape
  _shouldEqualWithin ⇐ {
    𝕨≡○≢𝕩 ? ∧´⥊𝕗≥|𝕨-𝕩 ? 1 ; ((Repr 𝕨)∾" ± "∾Repr 𝕗) Miss 𝕩
  }

  ShouldBeEmpty    ⇐ {0=≠⥊𝕩 ? 1 ; "an empty array" Miss 𝕩}
  ShouldNotBeEmpty ⇐ {0<≠⥊𝕩 ? 1 ; "an array that is not empty" Miss 𝕩}
  ShouldHaveLength ⇐ {𝕩≡≠𝕨 ? 1 ; ("length "∾Repr 𝕩) Miss 𝕨}
  ShouldContain    ⇐ {∨´(<𝕩)≡¨⥊𝕨 ? 1 ; ("an array with "∾Repr 𝕩) Miss 𝕨}
  ShouldNotContain ⇐ {¬∨´(<𝕩)≡¨⥊𝕨 ? 1 ; ("an array without "∾Repr 𝕩) Miss 𝕨}

  ShouldBeGreaterThan ⇐ {1≡𝕨>𝕩 ? 1 ; ("more than "∾Repr 𝕩) Miss 𝕨}
  ShouldBeLessThan    ⇐ {1≡𝕨<𝕩 ? 1 ; ("less than "∾Repr 𝕩) Miss 𝕨}
  ShouldBeAtLeast     ⇐ {1≡𝕨≥𝕩 ? 1 ; ("at least "∾Repr 𝕩) Miss 𝕨}
  ShouldBeAtMost      ⇐ {1≡𝕨≤𝕩 ? 1 ; ("at most "∾Repr 𝕩) Miss 𝕨}

  # Any comparison: 3 < _should F x, or Function _should F x. _shouldNot is the opposite
  _should    ⇐ {𝕨 𝔽 _holds 𝕩 ? 1 ; ("fail"‿("expected "∾𝕨 𝔽 _asText 𝕩)) ! 0}
  _shouldNot ⇐ {¬𝕨 𝔽 _holds 𝕩 ? 1 ; ("fail"‿("did not expect "∾𝕨 𝔽 _asText 𝕩)) ! 0}

  # {𝕊 ·: call} _shouldError @. A check that fails inside the call is not the expected error
  _shouldError ⇐ {
    ok‿result ← 𝕨 (1⋈𝔽)⎊{𝕩 ⋄ 0‿(•CurrentError @)} 𝕩          # the result of the call, or its error
    {ok ? "an error" Miss result ; FromCheck result ? result ! 0 ; 1}
  }
}

# 1‿@ if 𝔽𝕩 succeeds, 0‿error if it fails
_try ← {F _𝕣 x: {𝕊 ·: F x ⋄ 1‿@}⎊{𝕊 ·: 0‿(•CurrentError @)} @}

# An error as a string. `!` accepts any value as its message
Message ← {IsString 𝕩 ? 𝕩 ; Repr 𝕩}

# A test has a description, and either Test or Throws
IsTest ← {6≠•Type 𝕩 ? 0 ; (𝕩 •ns.Has "description") ∧ 1=+´(𝕩⊸•ns.Has)¨"test"‿"throws"}

# 𝕨: 1 to run the ignored tests too ; 𝕩: test
# Result: description‿outcome
RunTest ← {all 𝕊 test:
  ignore ← (¬all) ∧ {0≢𝕩.ignore}⎊0 test
  Outcome ← {𝕊 ·:
    ok‿thrown ← {
      test •ns.Has "throws" ? {𝕊 ·: test.Throws assert._shouldError @} _try @ ;
      test.Test _try @
    }
    {ok ? pass ; FromCheck thrown ? thrown ; Error Message thrown}
  }
  ⟨test.description, {ignore ? ignored ; Outcome @}⟩
}

# As RunTest, on a suite. Result: the list of results
RunSuite ← {all 𝕊 suite:
  {
    1≠=suite ? ⟨"Suite"‿(Error "not a list of tests")⟩ ;
    0=≠suite ? ⟨"Suite"‿(Error "the list has no tests")⟩ ;
    (1+↕≠suite) {IsTest 𝕩 ? all RunTest 𝕩 ; ⟨"Test "∾•Fmt 𝕨, Error "not a namespace with description, and Test or Throws"⟩}¨ suite
  }
}

# As RunSuite, on the path of a test file, relative to the current directory.
# "--list" asks the RunTests of the file for the suite, without running it
RunFile ← {all 𝕊 file:
  path ← {'/'=⊑file ? file ; •wdpath∾"/"∾file}
  suite ← @
  ok‿thrown ← {𝕊 ·: suite ↩ ⟨"--list"⟩ •Import path} _try @
  {ok ? all RunSuite suite ; ⟨"Loading the file"‿(Error Message thrown)⟩}
}

# 1 if nothing failed. Ignored tests do not count as failures
Ok ← {∧´{𝕊 description‿outcome: ∨´(⊑Describe outcome)⊸≡¨"pass"‿"ignored"}¨𝕩}

# Results → text, one line for each test and one for each message
Report ← {𝕊 results:
  width ← 3+⌈´≠∘⊑¨results
  Word ← {(⊑"pass"‿"fail"‿"ignored"⊐<𝕩)⊑⟨"OK","Fail","Ignored","Error"⟩}
  lines ← {𝕊 description‿outcome:
    status‿message ← Describe outcome
    ∾⟨description,' '∾(width-≠description)⥊'.'," ",Word status,lf,{0=≠message ? "" ; ∾⟨"  ",message,lf⟩}⟩
  }¨results
  statuses ← {𝕊 description‿outcome: ⊑Describe outcome}¨results
  Count ← {(•Fmt +´𝕩⊸≡¨statuses)∾" "∾𝕩}
  ∾lines∾⟨Count "pass",", ",Count "fail",", ",Count "error",", ",Count "ignored",lf⟩
}

# The last line of a test file: •args RunTests suite
# Runs the suite, shows the report and exits, with 1 if a test fails. "--all" also runs the ignored tests
RunTests ← {args 𝕊 suite:
  Has ← {∨´(<𝕩)≡¨args}
  {
    Has "--list" ? suite ;
    results ← (Has "--all") RunSuite suite
    •Out Report results
    •Exit ¬Ok results
  }
}
