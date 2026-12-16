# Writes the test files of practice exercises from their canonical data and template.
#
#   bqn bin/test_generator.bqn leap hamming    the named exercises
#   bqn bin/test_generator.bqn                 every exercise with a template
#   bqn bin/test_generator.bqn --check [...]   write nothing; fail if a file is out of date
#
# The template is .meta/template.bqn.tmpl. See tools/generator/README.md.
⟨Generate⟩ ← •Import "../tools/generator/generate.bqn"

practice ← •path∾"/../exercises/practice/"
check ← ∨´"--check"⊸≡¨•args
Template ← {•file.Exists ∾⟨practice,𝕩,"/.meta/template.bqn.tmpl"⟩}
slugs ← {0<≠𝕩 ? 𝕩 ; ∧Template¨⊸/•file.List practice} (¬"--check"⊸≡¨)⊸/•args

Snake ← {'_'¨⌾(('-'=𝕩)⊸/)𝕩}

# 1 if the test file was out of date and has not been written
stale ← +´ {𝕊 slug:
  file ← ∾⟨practice,slug,"/",Snake slug,"_test.bqn"⟩
  text ← Generate slug
  same ← {•file.Exists 𝕩 ? text≡•FChars 𝕩 ; 0} file
  {𝕊·:
    same ? {check ? 0 ; •Out slug∾": unchanged" ⋄ 0} ;
    check ? •Out slug∾": out of date" ⋄ 1 ;
    file •FChars text ⋄ •Out slug∾": written" ⋄ 0
  }@
}¨ slugs

{0<𝕩 ? •Exit 1 ; @} stale
{𝕩 ? •Out (•Fmt ≠slugs)∾" test file(s) up to date" ; @} check
