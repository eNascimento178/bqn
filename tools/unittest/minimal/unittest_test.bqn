# Tests of the minimal version, with plain assertions: bqn tools/unittest/minimal/unittest_test.bqn
⟨assert, RunTest, Report⟩ ← •Import "unittest.bqn"

lf ← @+10
here ← •path∾"/"
_gives ← {F _𝕣 status: ("a"‿status) ≡ RunTest {description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: F @}}}

"equal"            ! {𝕊·: 1‿2 assert.ShouldEqual 1‿2} _gives "pass"
"not equal"        ! {𝕊·: 1 assert.ShouldEqual 2} _gives "fail"
"other shape"      ! {𝕊·: 5 assert.ShouldEqual ⟨5⟩} _gives "fail"
"rounding"         ! {𝕊·: 0.3 assert.ShouldEqual 0.1+0.2} _gives "fail"
"within"           ! {𝕊·: 0.3 1e¯9 assert._shouldEqualWithin 0.1+0.2} _gives "pass"
"within, arrays"   ! {𝕊·: 1‿2 0.1 assert._shouldEqualWithin 1.05‿2} _gives "pass"
"not within"       ! {𝕊·: 3 0.1 assert._shouldEqualWithin 4} _gives "fail"
"within, shape"    ! {𝕊·: 1‿1 0.1 assert._shouldEqualWithin 1} _gives "fail"
"an error"         ! {𝕊·: "why" ! 0} _gives "fail"
"the first fails"  ! {𝕊·: 1 assert.ShouldEqual 2 ⋄ 1 assert.ShouldEqual 1} _gives "fail"

"ignored"          ! "a"‿"ignored" ≡ RunTest {description ⇐ "a" ⋄ ignore ⇐ 1 ⋄ Test ⇐ {𝕊 ·: !0}}
"ignore set to 0"  ! "a"‿"pass" ≡ RunTest {description ⇐ "a" ⋄ ignore ⇐ 0 ⋄ Test ⇐ {𝕊 ·: 1}}

"report" ! (∾⟨"a .... pass",lf,"bc ... fail",lf,"c .... ignored",lf,"1 pass, 1 fail, 1 ignored",lf⟩) ≡ Report ⟨"a"‿"pass","bc"‿"fail","c"‿"ignored"⟩

"a file that passes" ! 0 = ⊑•SH "bqn"‿(here∾"tests/leap/leap_test.bqn")

•Out "All tests passed"
