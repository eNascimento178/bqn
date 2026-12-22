Lower ← {𝕩+32×(𝕩≥'A')∧𝕩≤'Z'}
Words ← {s ← ' '≠𝕩 ⋄ (¯1+s×+`s>»s)⊔𝕩}
IsNumber ← {d ← ('-'=⊑𝕩)↓𝕩 ⋄ (0<≠d)∧∧´d∊'0'+↕10}

Evaluate ⇐ {
  stack ← ⟨⟩
  names ← ⟨⟩ ⋄ definitions ← ⟨⟩            # the newest first
  Pop ← {𝕊 n:
    "empty stack" ! 0<≠stack
    "only one value on the stack" ! n≤≠stack
    top ← (-n)↑stack ⋄ stack ↩ (-n)↓stack ⋄ top
  }
  Push ← {stack ∾↩ 𝕩}
  builtins ← "+"‿"-"‿"*"‿"/"‿"dup"‿"drop"‿"swap"‿"over"
  actions ← ⟨
    {𝕊: a‿b ← Pop 2 ⋄ Push a+b}
    {𝕊: a‿b ← Pop 2 ⋄ Push a-b}
    {𝕊: a‿b ← Pop 2 ⋄ Push a×b}
    {𝕊: a‿b ← Pop 2 ⋄ "divide by zero" ! b≠0 ⋄ Push ⌊a÷b}
    {𝕊: Push 2⥊Pop 1}
    {𝕊: Pop 1}
    {𝕊: Push ⌽Pop 2}
    {𝕊: a‿b ← Pop 2 ⋄ Push a‿b‿a}
  ⟩
  Expand ← {i ← ⊑names⊐<𝕩 ⋄ i<≠names ? i⊑definitions ; ⟨𝕩⟩}
  Run ← {
    IsNumber 𝕩 ? Push •ParseFloat 𝕩 ;
    (≠builtins)>i←⊑builtins⊐<𝕩 ? i◶actions @ ;
    "undefined operation" ! 0
  }
  Define ← {𝕊 name‿body:
    "illegal operation" ! ¬IsNumber name
    definitions ∾˜↩ <∾⟨⟨⟩⟩∾Expand¨body  # words are looked up when defined
    names ∾˜↩ <name
  }
  Line ← {
    w ← Words Lower 𝕩
    ":"≡⊑w ? Define ⟨1⊑w, 2↓¯1↓w⟩ ;
    Run¨∾Expand¨Words Lower 𝕩
  }
  Line¨𝕩
  stack
}
