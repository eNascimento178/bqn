# Tests of the Exercism version, with plain assertions: bqn tools/unittest/exercism/unittest_test.bqn
framework ← •Import "unittest.bqn"
⟨Check⟩ ← •Import "../shared_test.bqn"
Check framework

⟨assert, RunSuite, Report, Ok⟩ ← framework
lf ← @+10
here ← •path∾"/"
Execute ← {𝕊 name: •SH "bqn"‿(here∾name)}       # exit code‿output‿errors
_fails ← {F _𝕣 x: {𝕊 ·: F x ⋄ 0}⎊1 @}

"a file that passes" ! 0 = ⊑Execute "tests/leap/leap_test.bqn"

"report" ! (∾⟨
  "a .... OK",lf
  "bc ... Fail",lf,"  expected ""x"", got 2",lf
  "d .... Fail",lf,"  why",lf,"  hint: try this",lf
  "e .... Error",lf,"  why",lf,"  hint: try that",lf
  "f .... Ignored",lf
  "1 pass, 2 fail, 1 error, 1 ignored",lf
⟩) ≡ Report ⟨
  ⟨"a", ⟨"pass"⟩, "not shown"⟩
  ⟨"bc", ⟨"fail","x",2⟩, ""⟩
  ⟨"d", ⟨"fail","why"⟩, "try this"⟩
  ⟨"e", ⟨"error","why"⟩, "try that"⟩
  ⟨"f", ⟨"ignored"⟩, "not shown"⟩
⟩

# The hint of a test
"hint"          ! ⟨⟨"a", "fail"‿1‿2, "look"⟩⟩ ≡ RunSuite ⟨{description ⇐ "a" ⋄ hint ⇐ "look" ⋄ Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 2}}⟩
"no hint"       ! ⟨⟨"a", ⟨"pass"⟩, ""⟩⟩ ≡ RunSuite ⟨{description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: 1}}⟩
"not a string"  ! "5" ≡ 2⊑⊑RunSuite ⟨{description ⇐ "a" ⋄ hint ⇐ 5 ⋄ Test ⇐ {𝕊 ·: 1}}⟩

# The automatic hints: the third line of the report
_hints ← {expected‿got _𝕣 hint:
  (∾⟨"a ... Fail",lf,"  expected ",•Repr expected,", got ",•Repr got,lf,{0=≠hint ? "" ; ∾⟨"  ",hint,lf⟩},"0 pass, 1 fail, 0 error, 0 ignored",lf⟩)
  ≡ Report ⟨⟨"a", "fail"‿expected‿got, ""⟩⟩
}
"a column"          ! ⟨1‿2, 2‿1⥊1‿2⟩ _hints "same values, but the shape is 2‿1, not ⟨2⟩"
"a list of one"     ! ⟨5, ⟨5⟩⟩ _hints "same values, but the shape is ⟨1⟩, not ⟨⟩"
"string, character" ! ⟨"a", 'a'⟩ _hints "same values, but the shape is ⟨⟩, not ⟨1⟩"
"enclosed"          ! ⟨5, <5⟩ _hints "same value, but one of them is enclosed"
"table, rows"       ! ⟨2‿2⥊↕4, ⟨0‿1,2‿3⟩⟩ _hints "same values, but nested differently"
"joined strings"    ! ⟨"ab"‿"c", "abc"⟩ _hints "same values, but nested differently"
"rounding"          ! ⟨0.3, 0.1+0.2⟩ _hints "equal, except for rounding"
"rounding, nested"  ! ⟨⟨1,2‿0.3⟩, ⟨1,2‿(0.1+0.2)⟩⟩ _hints "equal, except for rounding"
"rounding, mixed"   ! ⟨⟨"a",0.3⟩, ⟨"a",0.1+0.2⟩⟩ _hints "equal, except for rounding"
"whole numbers"     ! ⟨1000000000, 1000000001⟩ _hints ""
"mixed numbers"     ! ⟨1000000000‿0.5, 1000000001‿0.5⟩ _hints ""
"not close"         ! ⟨0.3, 0.31⟩ _hints ""
"other order"       ! ⟨1‿2, 2‿1⟩ _hints ""
"other types"       ! ⟨1‿'a', 0.5‿'b'⟩ _hints ""
"infinity"          ! ⟨∞, 0.5⟩ _hints ""

"a failure is not ok" ! ¬Ok ⟨⟨"a", ⟨"pass"⟩, ""⟩, ⟨"b", "fail"‿1‿2, ""⟩⟩
"ignored is ok"       ! Ok ⟨⟨"a", ⟨"pass"⟩, ""⟩, ⟨"b", ⟨"ignored"⟩, ""⟩⟩

# Report and Ok refuse what is not an outcome: an unknown tag, a missing field, no list
bad ← ⟨⟨"fial",1,2⟩, "fail"‿1, "pass", ⟨"pass",""⟩, 5⟩
"report refuses" ! ∧´{Report _fails ⟨⟨"a",𝕩,""⟩⟩}¨bad
"ok refuses"     ! ∧´{Ok _fails ⟨⟨"a",𝕩,""⟩⟩}¨bad

•Out "All tests passed"
