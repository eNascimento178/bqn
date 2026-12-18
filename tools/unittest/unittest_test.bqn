# Tests of the framework, with plain assertions: bqn tools/unittest/unittest_test.bqn
⟨RunFile, RunSuite, Report, Ok, assert⟩ ← •Import "unittest.bqn"

here ← •path∾"/"
Tags ← {⊑1⊑𝕩}¨
_fails ← {F _𝕣 x: {𝕊 ·: F x ⋄ 0}⎊1 @}
demo ← 0 RunFile here∾"demo/demo_test.bqn"
all ← 1 RunFile here∾"demo/demo_test.bqn"
good ← {description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1}}

"outcomes" ! ⟨"pass","fail","error","pass","fail","fail","ignored","pass","fail"⟩ ≡ Tags demo
"the values of assert.ShouldEqual"   ! "fail"‿3‿2 ≡ 1⊑1⊑demo
"message of the solution"     ! "error"‿"not an even number" ≡ 1⊑2⊑demo
"a missing error"             ! ⟨"fail","expected an error, got 2"⟩ ≡ 1⊑4⊑demo
"a check before the error"    ! "fail"‿3‿2 ≡ 1⊑5⊑demo
"the second check fails"      ! "fail"‿4‿3 ≡ 1⊑8⊑demo
"an ignored description"      ! "an ignored test" ≡ ⊑6⊑demo
"all runs the ignored tests"  ! ⟨"pass"⟩ ≡ 1⊑6⊑all
"ignore set to 0"             ! ⟨"pass"⟩ ≡ Tags 0 RunSuite ⟨{description ⇐ "a" ⋄ ignore ⇐ 0 ⋄ Test ⇐ {𝕊 ·: 1}}⟩
"an error with no check"      ! ⟨"error"⟩ ≡ Tags 0 RunSuite ⟨{description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: !0}}⟩
"_shouldError"                ! "pass"‿"fail" ≡ Tags 0 RunSuite {𝕊 x: {description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: {𝕊 ·: 1‿2+x} assert._shouldError @}}}¨⟨1‿2‿3,3‿4⟩
"Throws"                      ! "pass"‿"fail" ≡ Tags 0 RunSuite {𝕊 x: {description ⇐ "a" ⋄ Throws ⇐ {𝕊 ·: 1‿2+x}}}¨⟨1‿2‿3,3‿4⟩
"a wrong value in Throws"     ! ("fail"‿3‿2) ≡ 1⊑⊑0 RunSuite ⟨{description ⇐ "a" ⋄ Throws ⇐ {𝕊 ·: 3 assert.ShouldEqual 2}}⟩
"Throws, got a function"      ! ("fail"‿"expected an error, got (function block)") ≡ 1⊑⊑0 RunSuite ⟨{description ⇐ "a" ⋄ Throws ⇐ {𝕊 ·: ⊑⟨{𝕩}⟩}}⟩
"both Test and Throws"        ! ⟨"error"⟩ ≡ Tags 0 RunSuite ⟨{description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: 1} ⋄ Throws ⇐ {𝕊 ·: !0}}⟩
"an ignored Throws"           ! ⟨"ignored"⟩ ≡ Tags 0 RunSuite ⟨{description ⇐ "a" ⋄ ignore ⇐ 1 ⋄ Throws ⇐ {𝕊 ·: 1}}⟩
"a failure is not ok"         ! ¬Ok demo
"ignored is ok"               ! Ok ⟨"a"‿⟨"pass"⟩,"b"‿⟨"ignored"⟩⟩
"a missing error is not ok"   ! ¬Ok ⟨"a"‿⟨"fail","expected an error"⟩⟩
"no description or Test"      ! "pass"‿"error"‿"error"‿"error" ≡ Tags 0 RunSuite ⟨good, {description ⇐ "b"}, {Test ⇐ {𝕊 ·: 1}}, 5⟩
"an empty list"               ! ⟨"error"⟩ ≡ Tags 0 RunSuite ⟨⟩
"not a list"                  ! ⟨"error"⟩ ≡ Tags 0 RunSuite good
"a missing file"              ! ⟨"error"⟩ ≡ Tags 0 RunFile here∾"missing.bqn"
"a file that is no suite"     ! ⟨"error"⟩ ≡ Tags 0 RunFile here∾"tests/leap/leap.bqn"

lf ← @+10
"report" ! (∾⟨
  "a .... OK",lf
  "bc ... Fail",lf,"  expected ""x"", got 2",lf
  "d .... Fail",lf,"  expected an error",lf
  "e .... Error",lf,"  why",lf
  "f .... Ignored",lf
  "1 pass, 2 fail, 1 error, 1 ignored",lf
⟩) ≡ Report ⟨"a"‿⟨"pass"⟩, "bc"‿⟨"fail","x",2⟩, "d"‿⟨"fail","expected an error"⟩, "e"‿⟨"error","why"⟩, "f"‿⟨"ignored"⟩⟩

# Values that •Repr does not accept, and errors that are not strings
_run ← {F _𝕣 x: Report 0 RunSuite ⟨{description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: F x}}⟩}
"got a function"       ! ∨´"expected 1, got (function block)"⊸≡˘32↕{𝕊 x: 1 assert.ShouldEqual ⊑x}_run ⟨{𝕩}⟩
"throws a function"    ! ∨´"1 error"⊸≡˘7↕{𝕊 x: x ! 0}_run ⟨{𝕩}⟩
"throws an empty list" ! ∨´"1 error"⊸≡˘7↕{𝕊 x: x ! 0}_run ⟨⟩

# The other checks. _says: the message of a failure
_passes ← {F _𝕣 x: ⟨"pass"⟩ ≡ 1⊑⊑0 RunSuite ⟨{description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: F x}}⟩}
_says ← {F _𝕣 message: ("fail"‿message) ≡ 1⊑⊑0 RunSuite ⟨{description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: F @}}⟩}
"ShouldBe"         ! {𝕊·: 1‿2 assert.ShouldBe 1‿2} _passes @
"ShouldNotEqual"   ! {𝕊·: 1 assert.ShouldNotEqual 2} _passes @
"ShouldNotEqual"   ! {𝕊·: "a" assert.ShouldNotEqual "a"} _says "expected anything but ""a"", got ""a"""
"ShouldBeTrue"     ! {𝕊·: assert.ShouldBeTrue 1} _passes @
"ShouldBeTrue"     ! ("fail"‿1‿0) ≡ 1⊑⊑0 RunSuite ⟨{description ⇐ "a" ⋄ Test ⇐ {𝕊·: assert.ShouldBeTrue 0}}⟩
"ShouldBeFalse"    ! {𝕊·: assert.ShouldBeFalse 0} _passes @
"within"           ! {𝕊·: 3.14 0.01 assert._shouldEqualWithin π} _passes @
"within, arrays"   ! {𝕊·: 1‿2 0.1 assert._shouldEqualWithin 1.05‿2} _passes @
"within"           ! {𝕊·: 3 0.1 assert._shouldEqualWithin 4} _says "expected 3 ± 0.1, got 4"
"within, shape"    ! {𝕊·: 1‿2 0.1 assert._shouldEqualWithin 1‿2‿3} _says "expected 1‿2 ± 0.1, got 1‿2‿3"
"ShouldBeEmpty"    ! {𝕊·: assert.ShouldBeEmpty ""} _passes @
"ShouldBeEmpty"    ! {𝕊·: assert.ShouldBeEmpty 5} _says "expected an empty array, got 5"
"ShouldNotBeEmpty" ! {𝕊·: assert.ShouldNotBeEmpty "a"} _passes @
"ShouldNotBeEmpty" ! {𝕊·: assert.ShouldNotBeEmpty ""} _says "expected an array that is not empty, got ⟨⟩"
"ShouldHaveLength" ! {𝕊·: "abc" assert.ShouldHaveLength 3} _passes @
"ShouldHaveLength" ! {𝕊·: "ab" assert.ShouldHaveLength 3} _says "expected length 3, got ""ab"""
"ShouldContain"    ! {𝕊·: "ab"‿"c" assert.ShouldContain "c"} _passes @
"ShouldContain"    ! {𝕊·: 1‿2 assert.ShouldContain 3} _says "expected an array with 3, got 1‿2"
"contain, empty"   ! {𝕊·: "" assert.ShouldContain 'a'} _says "expected an array with 'a', got ⟨⟩"
"ShouldNotContain" ! {𝕊·: 1‿2 assert.ShouldNotContain 3} _passes @
"ShouldNotContain" ! {𝕊·: 1‿2 assert.ShouldNotContain 2} _says "expected an array without 2, got 1‿2"
"greater"          ! {𝕊·: 4 assert.ShouldBeGreaterThan 3} _passes @
"greater"          ! {𝕊·: 3 assert.ShouldBeGreaterThan 3} _says "expected more than 3, got 3"
"less"             ! {𝕊·: 2 assert.ShouldBeLessThan 3} _passes @
"less"             ! {𝕊·: 3 assert.ShouldBeLessThan 3} _says "expected less than 3, got 3"
"at least"         ! {𝕊·: 3 assert.ShouldBeAtLeast 3} _passes @
"at least"         ! {𝕊·: 2 assert.ShouldBeAtLeast 3} _says "expected at least 3, got 2"
"at most"          ! {𝕊·: 3 assert.ShouldBeAtMost 3} _passes @
"at most"          ! {𝕊·: 4 assert.ShouldBeAtMost 3} _says "expected at most 3, got 4"

"_should"          ! {𝕊·: 1‿2 ≡assert._should 1‿2} _passes @
"_should"          ! {𝕊·: 3 >assert._should 5} _says "expected 3 > 5"
"_should, 1 arg"   ! {𝕊·: {𝕩>3}assert._should 5} _passes @
"_should, 1 arg"   ! {𝕊·: {𝕩>3}assert._should 2} _says "expected (function block) 2"
"_should, train"   ! {𝕊·: "ab" ≡○≠assert._should "c"} _says "expected ""ab"" ≡○≠ ""c"""
"_shouldNot"       ! {𝕊·: 3 >assert._shouldNot 5} _passes @
"_shouldNot"       ! {𝕊·: 1 ≡assert._shouldNot 1} _says "did not expect 1 ≡ 1"
"_should, member"  ! {𝕊·: 'a' ∊assert._should "abc"} _passes @
"_shouldNot, member" ! {𝕊·: 'a' ∊assert._shouldNot "abc"} _says "did not expect 'a' ∊ ""abc"""
"_should, a list"  ! ("error"‿"the function of _should has to give 1 or 0") ≡ 1⊑⊑0 RunSuite ⟨{description ⇐ "a" ⋄ Test ⇐ {𝕊·: 1‿2 =assert._shouldNot 1‿2}}⟩

# Report and Ok refuse what is not an outcome: an unknown tag, a missing field, no list
bad ← ⟨⟨"fial",1,2⟩, "fail"‿1, "pass", ⟨"pass",""⟩, 5⟩
"report refuses" ! ∧´{Report _fails ⟨"a"‿𝕩⟩}¨bad
"ok refuses"     ! ∧´{Ok _fails ⟨"a"‿𝕩⟩}¨bad

•Out "All tests passed"
