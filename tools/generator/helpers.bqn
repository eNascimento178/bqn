# Functions every template can call: they write BQN values as source text.
⟨Str, Lit, Quote, Rows, Table, Name, True⟩⇐

IsStr ← {1=•Type 𝕩 ? 0 ; 1≠=𝕩 ? 0 ; ∧´2=•Type¨1⊸↑⎊⋈⍟(0=≠)𝕩}⎊0
Join ← {1↓∾𝕨⊸∾¨𝕩}

# What {{ }} writes: a string as it is, a number as BQN writes it
Str ← {IsStr 𝕩 ? 𝕩 ; •Repr 𝕩}

# "it""s": a string as a literal
# Control characters, such as tab and newline, are written as @+n, so that a test stays on one line:
# ("a"∾(@+⟨10⟩)∾"b")
Plain ← {∾⟨"""",(1+𝕩='"')/𝕩,""""⟩}
Codes ← {1=≠𝕩 ? ∾⟨"(@+⟨",•Repr⊑𝕩,"⟩)"⟩ ; ∾⟨"(@+",1↓∾'‿'⊸∾¨•Repr¨𝕩,")"⟩}
Parts ← {{(∧´𝕩<' ')◶⟨Plain,Codes∘-⟜@⟩𝕩}¨ (¯1++`1⌾⊑c≠»c←𝕩<' ')⊔𝕩}
Quote ← {
  ∧´𝕩≥' ' ? Plain 𝕩 ;
  {1=≠𝕩 ? ⊑𝕩 ; ∾⟨"(",1↓∾"∾"⊸∾¨𝕩,")"⟩} Parts 𝕩
}

# JSON constants: true and false are 1 and 0, null is @
Const ← {"true"‿"false"‿"null" (⊑⊐⟜<)◶⟨"1","0","@"⟩ 𝕩}
True ← {𝕩≡<"true"}

# The literal of any value, as a person would write it
Lit ← {
  2=•Type 𝕩 ? ∾⟨"'",⋈𝕩,"'"⟩ ;
  1=•Type 𝕩 ? •Repr 𝕩 ;
  0==𝕩 ? Const ⊑𝕩 ;
  IsStr 𝕩 ? Quote 𝕩 ;
  2==𝕩 ? ∾⟨"⟨",2↓∾{𝕊 k‿v: ∾⟨", ⟨",Quote k,", ",Lit v,"⟩"⟩}¨<˘⍉𝕩,"⟩"⟩ ;   # object
  0=≠𝕩 ? "⟨⟩" ;
  (1<≠𝕩) ∧ ∧´1=•Type¨𝕩 ? '‿' Join •Repr¨𝕩 ;
  ∾⟨"⟨",2↓∾", "⊸∾¨Lit¨𝕩,"⟩"⟩
}

# A list of equal-length rows as a table: >⟨1‿0, 0‿1⟩
Rows ← {0=≠𝕩 ? "0‿0⥊0" ; ∾⟨">",Lit 𝕩⟩}

# A list of equal-length rows as a table on several lines, for a field of a test:
# "[", then each row on its own line with six spaces before it, then "]" with four.
# An empty list is 0‿0⥊0
Table ← {0=≠𝕩 ? "0‿0⥊0" ; ∾⟨"[",∾{∾⟨@+10,"      ",Lit 𝕩⟩}¨𝕩,@+10,"    ]"⟩}

# leapYear → Leap_year
Name ← {𝕊 p: upper ← (p≥'A')∧p≤'Z' ⋄ Up ← -⟜32 ⋄ Up⌾⊑ ∾upper {𝕨 ? "_"∾⋈𝕩+32 ; ⋈𝕩}¨ p}
