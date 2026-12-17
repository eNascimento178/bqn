# Tests of the framework, with plain assertions: bqn tools/unittest/unittest_test.bqn
⟨RunFile, RunSuite, Report, Ok⟩ ← •Import "unittest.bqn"

here ← •path∾"/"
Statuses ← ⊑¨
demo ← 0 RunFile here∾"demo/demo_test.bqn"
all ← 1 RunFile here∾"demo/demo_test.bqn"
good ← {description ⇐ "a" ⋄ Test ⇐ {𝕊 t: 1 t.Equal 1}}

"outcomes" ! ⟨"pass","fail","error","pass","fail","fail","ignored","pass","fail"⟩ ≡ Statuses demo
"message of Equal"            ! "expected 3, got 2" ≡ 2⊑1⊑demo
"message of the solution"     ! "not an even number" ≡ 2⊑2⊑demo
"message of a missing error"  ! "expected an error" ≡ 2⊑4⊑demo
"a check beats an error flag" ! "expected 3, got 2" ≡ 2⊑5⊑demo
"the second check fails"      ! "expected 4, got 3" ≡ 2⊑8⊑demo
"an ignored description"      ! "an ignored test" ≡ 1⊑6⊑demo
"all runs the ignored tests"  ! "pass" ≡ ⊑6⊑all
"ignore set to 0"             ! ⟨"pass"⟩ ≡ Statuses 0 RunSuite ⟨{description ⇐ "a" ⋄ ignore ⇐ 0 ⋄ Test ⇐ {𝕊 t: 1}}⟩
"error set to 0"              ! ⟨"error"⟩ ≡ Statuses 0 RunSuite ⟨{description ⇐ "a" ⋄ error ⇐ 0 ⋄ Test ⇐ {𝕊 t: !0}}⟩
"a failure is not ok"         ! ¬Ok demo
"ignored is ok"               ! Ok ⟨⟨"pass","a",""⟩,⟨"ignored","b",""⟩⟩
"no description or Test"      ! "pass"‿"error"‿"error"‿"error" ≡ Statuses 0 RunSuite ⟨good, {description ⇐ "b"}, {Test ⇐ {𝕊 t: 1}}, 5⟩
"an empty list"               ! ⟨"error"⟩ ≡ Statuses 0 RunSuite ⟨⟩
"not a list"                  ! ⟨"error"⟩ ≡ Statuses 0 RunSuite good
"a missing file"              ! ⟨"error"⟩ ≡ Statuses 0 RunFile here∾"missing.bqn"
"a file that is no suite"     ! ⟨"error"⟩ ≡ Statuses 0 RunFile here∾"tests/leap/leap.bqn"

"report" ! (∾⟨"a .... OK",@+10,"bc ... Fail",@+10,"  why",@+10,"1 pass, 1 fail, 0 error, 0 ignored",@+10⟩) ≡ Report ⟨⟨"pass","a",""⟩,⟨"fail","bc","why"⟩⟩

•Out "All tests passed"
