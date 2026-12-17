# Unit test framework, inspired by J's general/unittest. See README.md.
#
# A suite is a list of tests. A test is a namespace with the fields
#   description   a string
#   Test          a function; its argument t has the checks, such as t.Equal
#   ignore        optional: 1 to skip the test
#   error         optional: 1 if the test has to give an error
⟨RunFile, RunSuite, Report, Ok⟩⇐

# The current error as a string. `!` accepts any value as its message
Message ← {𝕊 ·: m←•CurrentError @ ⋄ {𝕊 ·: ∧´2=•Type¨m ? m ; •Repr m}⎊(•Repr m) @}

# 1‿"" if 𝔽𝕩 succeeds, 0‿message if it fails
_try ← {F _𝕣 x: {𝕊 ·: F x ⋄ 1‿""}⎊{𝕊 ·: 0‿(Message @)} @}

# What a test receives as t
Checks ← {𝕊 ·:
  failed ⇐ 0                         # 1 after a check that failed, to tell it from an error
  Equal ⇐ {𝕨≡𝕩 ? 1 ; failed ↩ 1 ⋄ (∾⟨"expected ",•Repr 𝕨,", got ",•Repr 𝕩⟩) ! 0}
}

IsTest ← {6≠•Type 𝕩 ? 0 ; ∧´(𝕩⊸•ns.Has)¨"description"‿"test"}

# 𝕨: 1 to run the ignored tests too ; 𝕩: test
# Result: status‿description‿message, where status is "pass", "fail", "error" or "ignored"
RunTest ← {all 𝕊 test:
  ignored ← (¬all) ∧ {0≢𝕩.ignore}⎊0 test
  wanted ← {0≢𝕩.error}⎊0 test
  Outcome ← {𝕊 ·:
    t ← Checks @
    ok‿message ← test.Test _try t
    {
      t.failed   ? "fail"‿message ;
      ok∧wanted  ? "fail"‿"expected an error" ;
      ok∨wanted  ? "pass"‿"" ;
      "error"‿message
    }
  }
  status‿message ← {ignored ? "ignored"‿"" ; Outcome @}
  ⟨status,test.description,message⟩
}

# As RunTest, on a suite. Result: the list of results
RunSuite ← {all 𝕊 suite:
  {
    1≠=suite ? ⟨⟨"error","Suite","not a list of tests"⟩⟩ ;
    0=≠suite ? ⟨⟨"error","Suite","the list has no tests"⟩⟩ ;
    (1+↕≠suite) {IsTest 𝕩 ? all RunTest 𝕩 ; ⟨"error","Test "∾•Fmt 𝕨,"not a namespace with description and Test"⟩}¨ suite
  }
}

# As RunSuite, on the path of a test file, relative to the current directory.
# The value of a file that exports nothing is its last line: here, the suite
RunFile ← {all 𝕊 file:
  path ← {'/'=⊑file ? file ; •wdpath∾"/"∾file}
  suite ← @
  ok‿message ← {𝕊 ·: suite ↩ •Import path} _try @
  {ok ? all RunSuite suite ; ⟨⟨"error","Loading the file",message⟩⟩}
}

# 1 if nothing failed. Ignored tests do not count as failures
Ok ← {∧´{∨´(⊑𝕩)⊸≡¨"pass"‿"ignored"}¨𝕩}

# Results → text, one line for each test and one for each message
Report ← {𝕊 results:
  lf ← @+10
  width ← 3+⌈´≠∘(1⊸⊑)¨results
  Word ← {(⊑"pass"‿"fail"‿"ignored"⊐<𝕩)⊑⟨"OK","Fail","Ignored","Error"⟩}
  lines ← {𝕊 status‿description‿message:
    ∾⟨description,' '∾(width-≠description)⥊'.'," ",Word status,lf,{0=≠message ? "" ; ∾⟨"  ",message,lf⟩}⟩
  }¨results
  Count ← {(•Fmt +´(𝕩⊸≡⊑)¨results)∾" "∾𝕩}
  ∾lines∾⟨Count "pass",", ",Count "fail",", ",Count "error",", ",Count "ignored",lf⟩
}
