small ← "zero"‿"one"‿"two"‿"three"‿"four"‿"five"‿"six"‿"seven"‿"eight"‿"nine"‿"ten"‿"eleven"‿"twelve"‿"thirteen"‿"fourteen"‿"fifteen"‿"sixteen"‿"seventeen"‿"eighteen"‿"nineteen"
tens ← ""‿""‿"twenty"‿"thirty"‿"forty"‿"fifty"‿"sixty"‿"seventy"‿"eighty"‿"ninety"
scales ← " billion"‿" million"‿" thousand"‿""

Two ← {𝕩<20 ? 𝕩⊑small ; ((⌊𝕩÷10)⊑tens)∾{0=𝕩 ? "" ; "-"∾𝕩⊑small}10|𝕩}
Three ← {𝕩<100 ? Two 𝕩 ; ((⌊𝕩÷100)⊑small)∾" hundred"∾{0=𝕩 ? "" ; " "∾Two 𝕩}100|𝕩}

Say ⇐ {
  "input out of range" ! (0≤𝕩)∧𝕩<1e12
  𝕩=0 ? "zero" ;
  groups ← 1000|⌊𝕩÷1e9‿1e6‿1e3‿1          # thousands, from the largest
  1↓∾(groups>0)/groups {" "∾(Three 𝕨)∾𝕩}¨ scales
}
