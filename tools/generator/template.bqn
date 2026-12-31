# Template engine: turns a template into the text of a file.
# It knows nothing about Exercism. See README.md for the tags.
#
# The template is compiled to one BQN block, which is then evaluated:
#   text             →  an element of the list `texts`
#   {{ e }}          →  (Str (e))
#   {% raw %}        →  text up to {% endraw %}
#   {% for t in e %} →  {t 𝕊 ·: ∾⟨…⟩} on each element of e
#   {% if e %}       →  {𝕊 ·: (e) ? ∾⟨…⟩ ; ∾⟨…⟩}
⟨Tokenize, Compile, Render⟩⇐

lf ← @+10
Trim ← {𝕩/˜(∨`∧∨`⌾⌽)𝕩≠' '}
Has ← {(≠𝕨)≤≠𝕩 ? ∨´𝕨⍷𝕩 ; 0}
Find ← {𝕨 Has 𝕩 ? ⊑(𝕨⍷𝕩)⊐1 ; ≠𝕩}        # index of 𝕨 in 𝕩, ≠𝕩 if absent
Starts ← {𝕨≡(≠𝕨)↑𝕩}
Lines ← {t←𝕩∾(lf≠¯1⊑lf∾𝕩)/⋈lf ⋄ ¯1↓¨(+`»t=lf)⊔t}

opens ← ⟨"{%","{{","{#"⟩
closes ← ⟨"%}","}}","#}"⟩

endraw ← "{% endraw %}"
raw ← 0                                    # 1 between {% raw %} and {% endraw %}

# BQN source with the contents of its strings and characters blanked
# States: 0 code, 1 in a string, 2 after an opening ', 3 after the character
Next ← {0 𝕊 c: (c='"')+2×c=''' ; 1 𝕊 c: c≠'"' ; 2 𝕊 c: 3 ; 3 𝕊 c: 0}
Code ← {' '¨⌾((0≠0 Next` 𝕩)⊸/)𝕩}

# Index in 𝕩 of the closing mark of a tag of type 𝕨, ≠𝕩 if absent
Close ← {
  0 𝕊 x: "%}" Find Code x ;
  1 𝕊 x: c ← Code x ⋄ depth ← +`(c='{')-c='}' ⋄ ⊑((depth=¯1)∧(c='}')∧«c='}')⊐1 ;
  2 𝕊 x: "#}" Find x
}

# One line → list of kind‿text: kind is '%', '{' or '#' for a tag, 't' for text
Inline ← {
  0=≠𝕩 ? ⟨⟩ ;
  raw ?
    n ← endraw Find 𝕩
    raw ↩ n=≠𝕩
    ⟨⟨'t',n↑𝕩⟩⟩∾((¬raw)/⟨⟨'#',""⟩⟩)∾𝕊 (n+≠endraw)↓𝕩 ;
  3>k←⊑opens⊐<2↑𝕩 ?
    rest ← 2↓𝕩
    n ← k Close rest
    (∾⟨"template: ",k⊑opens," without ",k⊑closes," in: ",𝕩⟩) ! n<≠rest
    tag ← ⟨1⊑k⊑opens, Trim n↑rest⟩
    raw ↩ tag≡'%'‿"raw"
    ⟨tag⟩∾𝕊 (n+2)↓rest ;
  n ← ⌊´Find⟜𝕩¨opens
  ⟨⟨'t',n↑𝕩⟩⟩∾𝕊 n↓𝕩
}

# A line that holds only one {% %} or {# #} tag leaves no text behind
Tokenize ← {
  raw ↩ 0
  Blank ← {'t'‿x: ∧´x=' ' ; 𝕩: 0}
  tokens ← ∾ {
    all ← Inline 𝕩
    t ← (¬Blank¨all)/all
    {(1=≠t) ∧ ∨´"%#"=⊑⊑t∾⟨"t"⟩ ? t ; all∾⟨⟨'t',⋈lf⟩⟩}
  }¨ Lines 𝕩
  "template: a raw has no endraw" ! ¬raw
  tokens
}

# 𝕨: names bound to the context. Result: source‿texts
Compile ← {names 𝕊 template:
  texts ← ⟨⟩ ⋄ open ← ⟨⟩                # open: the closing code of each open tag
  Push ← {open ∾↩ ⟨𝕩⟩ ⋄ ""}
  Pop ← {𝕊 what: (∾⟨"template: ",what," without for or if"⟩)!0<≠open ⋄ r←¯1⊑open ⋄ open↓˜↩¯1 ⋄ r}
  Statement ← {
    "for " Starts 𝕩 ?
      i ← " in " Find 𝕩
      "template: write {% for name in list %}" ! i<≠𝕩
      Push "⟩}¨<@),"
      ∾⟨"(∾⟨""""⟩∾(",(i+4)↓𝕩,"){",4↓i↑𝕩," 𝕊 ·: ∾⟨"""","⟩ ;
    "if " Starts 𝕩 ? Push "⟩;""""}@)," ⋄ ∾⟨"({𝕊 ·: (",3↓𝕩,") ? ∾⟨"""","⟩ ;
    "else"≡𝕩 ? Pop 𝕩 ⋄ Push "⟩}@)," ⋄ "⟩;∾⟨""""," ;
    "end"≡𝕩 ? Pop 𝕩 ;
    "raw"≡𝕩 ? "" ;
    ("template: unknown statement: "∾𝕩) ! 0
  }
  code ← ∾ {
    𝕊 't'‿x: i←≠texts ⋄ texts∾↩⟨x⟩ ⋄ ∾⟨"(",•Fmt i,"⊑texts),"⟩ ;
    𝕊 '{'‿x: ∾⟨"(Str (",x,")),"⟩ ;
    𝕊 '%'‿x: Statement x ;
    𝕊 '#'‿x: ""
  }¨ Tokenize template
  "template: a for or an if has no end" ! 0=≠open
  ⟨∾⟨"{𝕊 ⟨texts,Str,",names,"⟩: ∾⟨"""",",code,"⟩}"⟩, texts⟩
}

# 𝕨: ⟨list of names, list of their values, Str⟩ ; 𝕩: template
Render ← {names‿values‿str 𝕊 template:
  source‿texts ← (1↓∾','⊸∾¨names) Compile template
  (•BQN source){𝔽𝕩} ⟨texts,str⟩∾values
}
