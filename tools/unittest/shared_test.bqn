# The tests of what the two versions have in common. Check takes a namespace with
#   assert     the checks
#   RunSuite   list of tests → list of results, which start with description‿outcome
Check ⇐ {𝕊 framework:
  ⟨assert, RunSuite⟩ ← framework
  Tags ← {⊑1⊑𝕩}¨
  good ← {description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1}}
  _passes ← {F _𝕣 x: ⟨"pass"⟩ ≡ 1⊑⊑RunSuite ⟨{description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: F x}}⟩}
  _says ← {F _𝕣 message: ("fail"‿message) ≡ 1⊑⊑RunSuite ⟨{description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: F @}}⟩}
  _differ ← {F _𝕣 ·: "fail" ≡ ⊑1⊑⊑RunSuite ⟨{description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: F @}}⟩}

  "ignore set to 0"             ! ⟨"pass"⟩ ≡ Tags RunSuite ⟨{description ⇐ "a" ⋄ ignore ⇐ 0 ⋄ Test ⇐ {𝕊 ·: 1}}⟩
  "an error with no check"      ! ⟨"error"⟩ ≡ Tags RunSuite ⟨{description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: !0}}⟩
  "Throws"                      ! "pass"‿"fail" ≡ Tags RunSuite {𝕊 x: {description ⇐ "a" ⋄ Throws ⇐ {𝕊 ·: 1‿2+x}}}¨⟨1‿2‿3,3‿4⟩
  "a wrong value in Throws"     ! ("fail"‿3‿2) ≡ 1⊑⊑RunSuite ⟨{description ⇐ "a" ⋄ Throws ⇐ {𝕊 ·: 3 assert.ShouldEqual 2}}⟩
  "Throws, got a function"      ! ("fail"‿"expected an error, got (function block)") ≡ 1⊑⊑RunSuite ⟨{description ⇐ "a" ⋄ Throws ⇐ {𝕊 ·: ⊑⟨{𝕩}⟩}}⟩
  "both Test and Throws"        ! ⟨"error"⟩ ≡ Tags RunSuite ⟨{description ⇐ "a" ⋄ Test ⇐ {𝕊 ·: 1} ⋄ Throws ⇐ {𝕊 ·: !0}}⟩
  "an ignored Throws"           ! ⟨"ignored"⟩ ≡ Tags RunSuite ⟨{description ⇐ "a" ⋄ ignore ⇐ 1 ⋄ Throws ⇐ {𝕊 ·: 1}}⟩
  "no description or Test"      ! "pass"‿"error"‿"error"‿"error" ≡ Tags RunSuite ⟨good, {description ⇐ "b"}, {Test ⇐ {𝕊 ·: 1}}, 5⟩
  "an empty list"               ! ⟨"error"⟩ ≡ Tags RunSuite ⟨⟩
  "not a list"                  ! ⟨"error"⟩ ≡ Tags RunSuite good
  "ShouldBe"         ! {𝕊·: 1‿2 assert.ShouldBe 1‿2} _passes @
  "be, rounding"     ! {𝕊·: 0.3 assert.ShouldBe 0.1+0.2} _passes @
  "be, mixed"        ! {𝕊·: ⟨"a",0.3⟩ assert.ShouldBe ⟨"a",0.1+0.2⟩} _passes @
  "be, enclosed"     ! {𝕊·: 5 assert.ShouldBe <5} _passes @
  "be, enclosed in"  ! {𝕊·: 1‿2 assert.ShouldBe ⟨1,<2⟩} _passes @
  "be, member"       ! {𝕊·: 1 assert.ShouldBe 'a'∊"abc"} _passes @
  "be, empty"        ! {𝕊·: "" assert.ShouldBe ""} _passes @
  "be, list of one"  ! {𝕊·: 5 assert.ShouldBe ⟨5⟩} _differ @
  "be, shape"        ! {𝕊·: 1‿2 assert.ShouldBe 2‿1⥊1‿2} _differ @
  "be, whole"        ! {𝕊·: 1000000000 assert.ShouldBe 1000000001} _differ @
  "be, value"        ! {𝕊·: 0.3 assert.ShouldBe 0.31} _differ @
  "be, infinity"     ! {𝕊·: ∞ assert.ShouldBe 0.5} _differ @
  "be, text"         ! {𝕊·: "ab" assert.ShouldBe "ac"} _differ @
  "be, function"     ! {𝕊·: 1 assert.ShouldBe ⊑⟨{𝕩}⟩} _differ @
  "equal, rounding"  ! {𝕊·: 0.3 assert.ShouldEqual 0.1+0.2} _differ @
  "equal, enclosed"  ! {𝕊·: 5 assert.ShouldEqual <5} _differ @
  "within"           ! {𝕊·: 3.14 0.01 assert._shouldEqualWithin π} _passes @
  "within, arrays"   ! {𝕊·: 1‿2 0.1 assert._shouldEqualWithin 1.05‿2} _passes @
  "within"           ! {𝕊·: 3 0.1 assert._shouldEqualWithin 4} _says "expected 3 ± 0.1, got 4"
  "within, shape"    ! {𝕊·: 1‿2 0.1 assert._shouldEqualWithin 1‿2‿3} _says "expected 1‿2 ± 0.1, got 1‿2‿3"
}
