# Template engine: turns a template into the text of a file.
# It knows nothing about Exercism. See README.md for the tags.
#
# The template is compiled to one BQN block, which is then evaluated:
#   text             →  an element of the list `texts`
#   {= e =}          →  (Str (e))
#   {% for t in e %} →  {t 𝕊 ·: ∾⟨…⟩} on each element of e
#   {% if e %}       →  {𝕊 ·: (e) ? ∾⟨…⟩ ; ∾⟨…⟩}
⟨Tokenize, Compile, Render⟩⇐

lf ← @+10
Trim ← {𝕩/˜(∨`∧∨`⌾⌽)𝕩≠' '}
Has ← {(≠𝕨)≤≠𝕩 ? ∨´𝕨⍷𝕩 ; 0}
Find ← {𝕨 Has 𝕩 ? ⊑(𝕨⍷𝕩)⊐1 ; ≠𝕩}        # index of 𝕨 in 𝕩, ≠𝕩 if absent
Starts ← {𝕨≡(≠𝕨)↑𝕩}
Lines ← {t←𝕩∾(lf≠¯1⊑lf∾𝕩)/⋈lf ⋄ ¯1↓¨(+`»t=lf)⊔t}

opens ← ⟨"{%","{=","{#"⟩
closes ← ⟨"%}","=}","#}"⟩

# One line → list of kind‿text: kind is '%', '=' or '#' for a tag, 't' for text
Inline ← {
  0=≠𝕩 ? ⟨⟩ ;
  3>k←⊑opens⊐<2↑𝕩 ?
    c ← k⊑closes
    (∾⟨"template: ",k⊑opens," without ",c," in: ",𝕩⟩) ! c Has 𝕩
    n ← c Find 𝕩
    ⟨⟨1⊑k⊑opens, Trim 2↓n↑𝕩⟩⟩∾𝕊 (n+2)↓𝕩 ;
  n ← ⌊´Find⟜𝕩¨opens
  ⟨⟨'t',n↑𝕩⟩⟩∾𝕊 n↓𝕩
}

# A line that holds only one {% %} or {# #} tag leaves no text behind
Tokenize ← {
  ∾ {
    t ← Inline Trim 𝕩
    (1=≠t) ∧ ∨´"%#"=⊑⊑t∾⟨"t"⟩ ? t ;
    (Inline 𝕩)∾⟨⟨'t',⋈lf⟩⟩
  }¨ Lines 𝕩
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
    ("template: unknown statement: "∾𝕩) ! 0
  }
  code ← ∾ {
    𝕊 't'‿x: i←≠texts ⋄ texts∾↩⟨x⟩ ⋄ ∾⟨"(",•Fmt i,"⊑texts),"⟩ ;
    𝕊 '='‿x: ∾⟨"(Str (",x,")),"⟩ ;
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
