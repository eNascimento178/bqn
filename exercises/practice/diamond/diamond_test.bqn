⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Rows⟩ ← •Import "diamond.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Degenerate case with a single 'A' row"
    Test ⇐ {𝕊 ·: ⟨"A"⟩ assert.ShouldEqual Rows "A"}
  }
  {
    description ⇐ "Degenerate case with no row containing 3 distinct groups of spaces"
    Test ⇐ {𝕊 ·: ⟨" A ", "B B", " A "⟩ assert.ShouldEqual Rows "B"}
  }
  {
    description ⇐ "Smallest non-degenerate case with odd diamond side length"
    Test ⇐ {𝕊 ·: ⟨"  A  ", " B B ", "C   C", " B B ", "  A  "⟩ assert.ShouldEqual Rows "C"}
  }
  {
    description ⇐ "Smallest non-degenerate case with even diamond side length"
    Test ⇐ {𝕊 ·: ⟨"   A   ", "  B B  ", " C   C ", "D     D", " C   C ", "  B B  ", "   A   "⟩ assert.ShouldEqual Rows "D"}
  }
  {
    description ⇐ "Largest possible diamond"
    Test ⇐ {𝕊 ·: ⟨"                         A                         ", "                        B B                        ", "                       C   C                       ", "                      D     D                      ", "                     E       E                     ", "                    F         F                    ", "                   G           G                   ", "                  H             H                  ", "                 I               I                 ", "                J                 J                ", "               K                   K               ", "              L                     L              ", "             M                       M             ", "            N                         N            ", "           O                           O           ", "          P                             P          ", "         Q                               Q         ", "        R                                 R        ", "       S                                   S       ", "      T                                     T      ", "     U                                       U     ", "    V                                         V    ", "   W                                           W   ", "  X                                             X  ", " Y                                               Y ", "Z                                                 Z", " Y                                               Y ", "  X                                             X  ", "   W                                           W   ", "    V                                         V    ", "     U                                       U     ", "      T                                     T      ", "       S                                   S       ", "        R                                 R        ", "         Q                               Q         ", "          P                             P          ", "           O                           O           ", "            N                         N            ", "             M                       M             ", "              L                     L              ", "               K                   K               ", "                J                 J                ", "                 I               I                 ", "                  H             H                  ", "                   G           G                   ", "                    F         F                    ", "                     E       E                     ", "                      D     D                      ", "                       C   C                       ", "                        B B                        ", "                         A                         "⟩ assert.ShouldEqual Rows "Z"}
  }
⟩
