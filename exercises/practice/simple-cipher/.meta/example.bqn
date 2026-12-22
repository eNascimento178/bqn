Key ⇐ {𝕊·: 'a'+100 •rand.Range 26}
Encode ⇐ {key 𝕊 text: 'a'+26|(text-'a')+(≠text)⥊key-'a'}
Decode ⇐ {key 𝕊 text: 'a'+26|(text-'a')-(≠text)⥊key-'a'}
