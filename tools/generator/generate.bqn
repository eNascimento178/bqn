# Generator: canonical data + template → the test file of one exercise.
⟨Generate, Context⟩⇐

⟨Parse⟩ ← •Import "json.bqn"
⟨Render⟩ ← •Import "template.bqn"
h ← •Import "helpers.bqn"
⟨Str, Quote⟩ ← h

root ← •path∾"/../../"
dirs ← ⟨root∾"problem-specifications/exercises/", root∾"../problem-specifications/exercises/"⟩
url ← "https://raw.githubusercontent.com/exercism/problem-specifications/main/exercises/"

# canonical-data.json: the submodule, a checkout next to the track, then GitHub
Read ← {
  file ← 𝕩∾"/canonical-data.json"
  found ← (•file.Exists¨)⊸/ dirs∾¨<file
  0<≠found ? •FChars ⊑found ;
  code‿out‿err ← •SH ⟨"curl","-fsSL",∾⟨url,𝕩,"/canonical-data.json"⟩⟩
  ("no canonical data for "∾𝕩) ! 0=code
  out
}

# Value of key 𝕨 in the object 𝕩 (keys≍values)
Get ← {k 𝕊 o: ("missing key: "∾k) ! ∨´(⊏o)≡¨<k ⋄ (⊑(⊏o)⊐<k)⊑1⊏o}
Key ← {k 𝕊 o: ∨´(⊏o)≡¨<k}

# Every case, with nested groups flattened
Cases ← {"cases" Key 𝕩 ? ∾𝕊¨"cases" Get 𝕩 ; ⟨𝕩⟩}

# The top-level groups, each with its cases flattened: a case outside a group is a group of its own
Groups ← {Cases¨ "cases" Get 𝕩}

# The uuids of tests.toml, without those marked include = false
Included ← {
  lines ← •FLines 𝕩
  sections ← 1↓(+`'['=⊑∘(∾⟜" ")¨lines)⊔lines
  {1↓¯1↓⊑𝕩}¨ (¬∘(∨´"include = false"⊸≡¨)¨)⊸/ sections
}

# Object → a namespace with the fields a template can use
Test ← {n 𝕊 case:
  description ⇐ "description" Get case
  property ⇐ "property" Get case
  uuid ⇐ "uuid" Get case
  expected ⇐ "expected" Get case
  input ← "input" Get case
  order ⇐ n
  desc ⇐ Quote description
  fullDescr ⇐ Quote ∾⟨property,": ",description⟩   # for when descriptions repeat
  inputs ⇐ {2==𝕩 ? 1⊏𝕩 ; ⟨⟩} input
  names ⇐ {2==𝕩 ? ⊏𝕩 ; ⟨⟩} input
  In ⇐ {𝕩 Get input}
  Out ⇐ {𝕩 Get expected}
  error ⇐ {2==𝕩 ? "error" Key 𝕩 ; 0} expected
  message ⇐ {𝕊 e: error ? Quote "error" Get e ; ""} expected
}

# The names a template sees: slug, tests, groups, and the helpers
# A group emptied by tests.toml is kept, so the others stay at their place
Context ← {𝕊 slug:
  data ← Parse Read slug
  included ← Included root∾"exercises/practice/"∾slug∾"/.meta/tests.toml"
  Keep ← {(("uuid"⊸Get¨𝕩)∊included)/𝕩}
  cases ← Keep¨ Groups data
  n ← ≠¨cases
  (slug∾": tests.toml includes no tests") ! 0<+´n
  tests ← (1+↕+´n) Test¨ ∾cases
  ⟨slug, tests, ((/n)∾≠n)⊔tests⟩
}

# ---- Layout ----

# The test runner takes the code of each test from the text of the test file
# (see the runner's bin/run.bqn), so the file must have this layout:
#   - each test is between a line "  {" and a line "  }", two spaces before the bracket;
#   - inside, every line that is not empty has at least four spaces before it;
#   - one test for each case, in order, with the description of its case.
# Lines of the test file, and the tests → the file, or an error that says what is wrong
lf ← @+10
Lines ← {t←𝕩∾(lf≠¯1⊑lf∾𝕩)/⋈lf ⋄ ¯1↓¨(+`»t=lf)⊔t}
Starts ← {𝕨≡(≠𝕨)↑𝕩}
Layout ← {slug‿tests 𝕊 text:
  Need ← {msg 𝕊 ok: (slug∾": "∾msg) ! ok}
  lines ← Lines text
  opens ← lines≡¨<"  {"
  closes ← lines≡¨<"  }"
  depth ← +`opens-closes
  "a line ""  {"" or ""  }"" is out of place" Need ∧´depth∊0‿1
  "a test has no line ""  }""" Need 0=¯1⊑0∾depth
  (∾⟨•Fmt +´opens," tests in the file, ",•Fmt ≠tests," cases in tests.toml"⟩) Need (≠tests)=+´opens
  blocks ← (¯1+((depth=1)∧¬opens)×+`opens)⊔lines
  "a line in a test has fewer than four spaces before it" Need ∧´{(0=≠𝕩)∨"    "Starts 𝕩}¨∾blocks
  Field ← {name 𝕊 block: ("    "∾name∾" ⇐ ")⊸Starts¨⊸/block}
  tests {t 𝕊 block:
    d ← "description" Field block
    ("a test must have exactly one description: "∾t.desc) Need 1=≠d
    ("the description is not the one of its case: "∾⊑d) Need ∨´(⊑d)⊸≡¨("    description ⇐ "∾⊢)¨t.desc‿t.fullDescr
    ("a test must have exactly one Test: "∾t.desc) Need 1=≠"Test" Field block
  }¨ blocks
  text
}

Generate ← {𝕊 slug:
  name‿tests‿groups ← Context slug
  template ← •FChars root∾"exercises/practice/"∾slug∾"/.meta/template.bqn.tmpl"
  names ← "slug"‿"tests"‿"groups"‿"⟨Lit,Quote,Rows,Table,Name,True⟩"
  slug‿tests Layout names‿⟨name,tests,groups,h⟩‿str Render template
}
