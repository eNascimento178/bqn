Daily_rate ⇐ {8 × 𝕩}

With_discount ⇐ {percent 𝕊 price: (price × 100 - percent) ÷ 100}

Monthly_rate ⇐ {percent 𝕊 hourly:
  full ← 22 × Daily_rate hourly
  percent With_discount full
}

Price_range ⇐ {hourly 𝕊 shortest‿longest:
  daily ← Daily_rate hourly
  ⟨daily × shortest, daily × longest⟩
}
