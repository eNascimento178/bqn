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

# The uuids of tests.toml, without those marked include = false
Included ← {
  lines ← •FLines 𝕩
  sections ← 1↓(+`'['=⊑∘(∾⟜" ")¨lines)⊔lines
  {1↓¯1↓⊑𝕩}¨ (¬∘(∨´"include = false"⊸≡¨)¨)⊸/ sections
}

# "property: description"
Long ← {∾⟨"property" Get 𝕩, ": ", "description" Get 𝕩⟩}

# Object → a namespace with the fields a template can use
Test ← {n‿width‿longwidth 𝕊 case:
  description ⇐ "description" Get case
  property ⇐ "property" Get case
  uuid ⇐ "uuid" Get case
  expected ⇐ "expected" Get case
  input ← "input" Get case
  order‿desc ⇐ n‿(width↑Quote description)
  long ⇐ longwidth↑Quote Long case         # for when descriptions repeat
  inputs ⇐ {2==𝕩 ? 1⊏𝕩 ; ⟨⟩} input
  names ⇐ {2==𝕩 ? ⊏𝕩 ; ⟨⟩} input
  In ⇐ {𝕩 Get input}
  Out ⇐ {𝕩 Get expected}
  error ⇐ {2==𝕩 ? "error" Key 𝕩 ; 0} expected
}

# The names a template sees: slug, tests, and the helpers
Context ← {𝕊 slug:
  data ← Parse Read slug
  toml ← root∾"exercises/practice/"∾slug∾"/.meta/tests.toml"
  cases ← (("uuid"⊸Get¨)⊸(∊⟜(Included toml)⊣))⊸/ Cases data
  (slug∾": tests.toml includes no tests") ! 0<≠cases
  width ← ⌈´≠∘Quote∘("description"⊸Get)¨cases
  longwidth ← ⌈´≠∘Quote∘Long¨cases
  ⟨slug, (1+↕≠cases) {⟨𝕨,width,longwidth⟩ Test 𝕩}¨ cases⟩
}

Generate ← {𝕊 slug:
  name‿tests ← Context slug
  template ← •FChars root∾"exercises/practice/"∾slug∾"/.meta/template.bqn.tmpl"
  names ← "slug"‿"tests"‿"⟨Lit,Quote,Rows,Name,True⟩"
  names‿⟨name,tests,h⟩‿str Render template
}
