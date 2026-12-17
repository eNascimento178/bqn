# Tests of the template engine: bqn tools/generator/template_test.bqn
⟨Tokenize, Render⟩ ← •Import "template.bqn"

lf ← @+10
Str ← {1=•Type 𝕩 ? •Fmt 𝕩 ; 𝕩}
T ← ⟨"n","xs"⟩‿⟨3, ⟨"a","b"⟩⟩‿str⊸Render
L ← {∾𝕩∾¨lf}                              # lines → text

"plain text is unchanged"       ! (L ⟨"a","","  b"⟩) ≡ T L ⟨"a","","  b"⟩
"a missing final line feed"     ! (L ⟨"a"⟩) ≡ T "a"
"value of an expression"        ! (L ⟨"n is 3!"⟩) ≡ T "n is {{ n }}!"
"a string is not quoted"        ! (L ⟨"a"⟩) ≡ T "{{ ⊑xs }}"
"for repeats its block"         ! (L ⟨"- a","- b"⟩) ≡ T L ⟨"{% for x in xs %}","- {{ x }}","{% end %}"⟩
"for over an empty list"        ! (L ⟨"z"⟩) ≡ T L ⟨"{% for x in ⟨⟩ %}","{{ x }}","{% end %}","z"⟩
"for inside a line"             ! (L ⟨"<a><b>"⟩) ≡ T "{% for x in xs %}<{{ x }}>{% end %}"
"for destructures its elements" ! (L ⟨"1a"⟩) ≡ T "{% for i‿x in ⟨1‿""a""⟩ %}{{ i }}{{ x }}{% end %}"
"nested for"                    ! (L ⟨"aaabbabb"⟩) ≡ T "{% for x in xs %}{% for y in xs %}{{ x }}{{ y }}{% end %}{% end %}"
"if true"                       ! (L ⟨"y"⟩) ≡ T "{% if n=3 %}y{% else %}n{% end %}"
"if false"                      ! (L ⟨"n"⟩) ≡ T "{% if n=4 %}y{% else %}n{% end %}"
"if without else"               ! (L ⟨""⟩) ≡ T "{% if n=4 %}y{% end %}"
"a comment leaves no line"      ! (L ⟨"a","b"⟩) ≡ T L ⟨"a","  {# note #}","b"⟩
"blocks of BQN are plain text"  ! (L ⟨"F ← {𝕩+1}"⟩) ≡ T "F ← {𝕩+1}"
"quotes in text"                ! (L ⟨"say ""hi"""⟩) ≡ T "say ""hi"""
"a mark written by a tag"       ! (L ⟨"{{ }} {%"⟩) ≡ T "{{ ""{{"" }} {{ ""}}"" }} {{ ""{%"" }}"
"nested blocks in a tag"        ! (L ⟨"4"⟩) ≡ T "{{ {{𝕩+1}𝕩}n}}"
"brace characters in a tag"     ! (L ⟨"1 }"⟩) ≡ T "{{ ≠⟨'}'⟩ }} {{ ⟨'}'⟩ }}"
"a quote character in a tag"    ! (L ⟨"1"⟩) ≡ T "{{ ≠⟨'""'⟩ }}"
"a closing mark in an if"       ! (L ⟨"y"⟩) ≡ T "{% if 2=≠""%}"" %}y{% end %}"
"an apostrophe in a comment"    ! (L ⟨"ab"⟩) ≡ T "a{# don't #}b"
"raw inside a line"             ! (L ⟨"a{{𝕩}}3"⟩) ≡ T "a{% raw %}{{𝕩}}{% endraw %}{{ n }}"
"raw over several lines"        ! (L ⟨"{{ n }}","","  ","{% end %}","3"⟩) ≡ T L ⟨"{% raw %}","{{ n }}","","  ","{% end %}","{% endraw %}","{{ n }}"⟩
"a raw without endraw"          ! T⎊1 "{% raw %}a"
"an endraw without raw"         ! T⎊1 "{% endraw %}"
"unbalanced braces in a tag"    ! T⎊1 "{{ n} }}"
"a tag without its end"         ! T⎊1 "{{ n"
"a for without end"             ! T⎊1 "{% for x in xs %}"
"an end without for"            ! T⎊1 "{% end %}"
"an unknown statement"          ! T⎊1 "{% while 1 %}"

•Out "All tests passed"
