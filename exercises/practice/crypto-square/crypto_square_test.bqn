⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Ciphertext⟩ ← •Import "crypto_square.bqn"

suite ⇐ ⟨
  {
    description ⇐ "empty plaintext results in an empty ciphertext"
    Test ⇐ {𝕊 ·: "" assert.ShouldEqual Ciphertext ""}
  }
  {
    description ⇐ "normalization results in empty plaintext"
    Test ⇐ {𝕊 ·: "" assert.ShouldEqual Ciphertext "... --- ..."}
  }
  {
    description ⇐ "Lowercase"
    Test ⇐ {𝕊 ·: "a" assert.ShouldEqual Ciphertext "A"}
  }
  {
    description ⇐ "Remove spaces"
    Test ⇐ {𝕊 ·: "b" assert.ShouldEqual Ciphertext "  b "}
  }
  {
    description ⇐ "Remove punctuation"
    Test ⇐ {𝕊 ·: "1" assert.ShouldEqual Ciphertext "@1,%!"}
  }
  {
    description ⇐ "9 character plaintext results in 3 chunks of 3 characters"
    Test ⇐ {𝕊 ·: "tsf hiu isn" assert.ShouldEqual Ciphertext "This is fun!"}
  }
  {
    description ⇐ "8 character plaintext results in 3 chunks, the last one with a trailing space"
    Test ⇐ {𝕊 ·: "clu hlt io " assert.ShouldEqual Ciphertext "Chill out."}
  }
  {
    description ⇐ "54 character plaintext results in 8 chunks, the last two with trailing spaces"
    Test ⇐ {𝕊 ·: "imtgdvs fearwer mayoogo anouuio ntnnlvt wttddes aohghn  sseoau " assert.ShouldEqual Ciphertext "If man was meant to stay on the ground, god would have given us roots."}
  }
⟩
