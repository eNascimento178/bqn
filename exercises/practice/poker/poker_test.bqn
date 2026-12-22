⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Best_hands⟩ ← •Import "poker.bqn"

suite ⇐ ⟨
  {
    description ⇐ "single hand always wins"
    Test ⇐ {𝕊 ·: ⟨"4S 5S 7H 8D JC"⟩ assert.ShouldEqual Best_hands ⟨"4S 5S 7H 8D JC"⟩}
  }
  {
    description ⇐ "highest card out of all hands wins"
    Test ⇐ {𝕊 ·: ⟨"3S 4S 5D 6H JH"⟩ assert.ShouldEqual Best_hands ⟨"4D 5S 6S 8D 3C", "2S 4C 7S 9H 10H", "3S 4S 5D 6H JH"⟩}
  }
  {
    description ⇐ "a tie has multiple winners"
    Test ⇐ {𝕊 ·: ⟨"3S 4S 5D 6H JH", "3H 4H 5C 6C JD"⟩ assert.ShouldEqual Best_hands ⟨"4D 5S 6S 8D 3C", "2S 4C 7S 9H 10H", "3S 4S 5D 6H JH", "3H 4H 5C 6C JD"⟩}
  }
  {
    description ⇐ "multiple hands with the same high cards, tie compares next highest ranked, down to last card"
    Test ⇐ {𝕊 ·: ⟨"3S 5H 6S 8D 7H"⟩ assert.ShouldEqual Best_hands ⟨"3S 5H 6S 8D 7H", "2S 5D 6D 8C 7S"⟩}
  }
  {
    description ⇐ "winning high card hand also has the lowest card"
    Test ⇐ {𝕊 ·: ⟨"2S 5H 6S 8D 7H"⟩ assert.ShouldEqual Best_hands ⟨"2S 5H 6S 8D 7H", "3S 4D 6D 8C 7S"⟩}
  }
  {
    description ⇐ "one pair beats high card"
    Test ⇐ {𝕊 ·: ⟨"2S 4H 6S 4D JH"⟩ assert.ShouldEqual Best_hands ⟨"4S 5H 6C 8D KH", "2S 4H 6S 4D JH"⟩}
  }
  {
    description ⇐ "highest pair wins"
    Test ⇐ {𝕊 ·: ⟨"2S 4H 6C 4D JD"⟩ assert.ShouldEqual Best_hands ⟨"4S 2H 6S 2D JH", "2S 4H 6C 4D JD"⟩}
  }
  {
    description ⇐ "both hands have the same pair, high card wins"
    Test ⇐ {𝕊 ·: ⟨"4H 4S AH JC 3D"⟩ assert.ShouldEqual Best_hands ⟨"4H 4S AH JC 3D", "4C 4D AS 5D 6C"⟩}
  }
  {
    description ⇐ "two pairs beats one pair"
    Test ⇐ {𝕊 ·: ⟨"4S 5H 4C 8C 5C"⟩ assert.ShouldEqual Best_hands ⟨"2S 8H 6S 8D JH", "4S 5H 4C 8C 5C"⟩}
  }
  {
    description ⇐ "both hands have two pairs, highest ranked pair wins"
    Test ⇐ {𝕊 ·: ⟨"2S 8H 2D 8D 3H"⟩ assert.ShouldEqual Best_hands ⟨"2S 8H 2D 8D 3H", "4S 5H 4C 8S 5D"⟩}
  }
  {
    description ⇐ "both hands have two pairs, with the same highest ranked pair, tie goes to low pair"
    Test ⇐ {𝕊 ·: ⟨"JD QH JS 8D QC"⟩ assert.ShouldEqual Best_hands ⟨"2S QS 2C QD JH", "JD QH JS 8D QC"⟩}
  }
  {
    description ⇐ "both hands have two identically ranked pairs, tie goes to remaining card (kicker)"
    Test ⇐ {𝕊 ·: ⟨"JD QH JS 8D QC"⟩ assert.ShouldEqual Best_hands ⟨"JD QH JS 8D QC", "JS QS JC 2D QD"⟩}
  }
  {
    description ⇐ "both hands have two pairs that add to the same value, win goes to highest pair"
    Test ⇐ {𝕊 ·: ⟨"7H 7S 2H 2S AC"⟩ assert.ShouldEqual Best_hands ⟨"6S 6H 3S 3H AS", "7H 7S 2H 2S AC"⟩}
  }
  {
    description ⇐ "two pairs first ranked by largest pair"
    Test ⇐ {𝕊 ·: ⟨"6S 2S 6H 7C 2C"⟩ assert.ShouldEqual Best_hands ⟨"5C 2S 5S 4H 4C", "6S 2S 6H 7C 2C"⟩}
  }
  {
    description ⇐ "three of a kind beats two pair"
    Test ⇐ {𝕊 ·: ⟨"4S 5H 4C 8S 4H"⟩ assert.ShouldEqual Best_hands ⟨"2S 8H 2H 8D JH", "4S 5H 4C 8S 4H"⟩}
  }
  {
    description ⇐ "both hands have three of a kind, tie goes to highest ranked triplet"
    Test ⇐ {𝕊 ·: ⟨"4S AH AS 8C AD"⟩ assert.ShouldEqual Best_hands ⟨"2S 2H 2C 8D JH", "4S AH AS 8C AD"⟩}
  }
  {
    description ⇐ "with multiple decks, two players can have same three of a kind, ties go to highest remaining cards"
    Test ⇐ {𝕊 ·: ⟨"4S AH AS 8C AD"⟩ assert.ShouldEqual Best_hands ⟨"5S AH AS 7C AD", "4S AH AS 8C AD"⟩}
  }
  {
    description ⇐ "a straight beats three of a kind"
    Test ⇐ {𝕊 ·: ⟨"3S 4D 2S 6D 5C"⟩ assert.ShouldEqual Best_hands ⟨"4S 5H 4C 8D 4H", "3S 4D 2S 6D 5C"⟩}
  }
  {
    description ⇐ "aces can end a straight (10 J Q K A)"
    Test ⇐ {𝕊 ·: ⟨"10D JH QS KD AC"⟩ assert.ShouldEqual Best_hands ⟨"4S 5H 4C 8D 4H", "10D JH QS KD AC"⟩}
  }
  {
    description ⇐ "aces can start a straight (A 2 3 4 5)"
    Test ⇐ {𝕊 ·: ⟨"4D AH 3S 2D 5C"⟩ assert.ShouldEqual Best_hands ⟨"4S 5H 4C 8D 4H", "4D AH 3S 2D 5C"⟩}
  }
  {
    description ⇐ "aces cannot be in the middle of a straight (Q K A 2 3)"
    Test ⇐ {𝕊 ·: ⟨"2C 3D 7H 5H 2S"⟩ assert.ShouldEqual Best_hands ⟨"2C 3D 7H 5H 2S", "QS KH AC 2D 3S"⟩}
  }
  {
    description ⇐ "both hands with a straight, tie goes to highest ranked card"
    Test ⇐ {𝕊 ·: ⟨"5S 7H 8S 9D 6H"⟩ assert.ShouldEqual Best_hands ⟨"4S 6C 7S 8D 5H", "5S 7H 8S 9D 6H"⟩}
  }
  {
    description ⇐ "even though an ace is usually high, a 5-high straight is the lowest-scoring straight"
    Test ⇐ {𝕊 ·: ⟨"2H 3C 4D 5D 6H"⟩ assert.ShouldEqual Best_hands ⟨"2H 3C 4D 5D 6H", "4S AH 3S 2D 5H"⟩}
  }
  {
    description ⇐ "flush beats a straight"
    Test ⇐ {𝕊 ·: ⟨"2S 4S 5S 6S 7S"⟩ assert.ShouldEqual Best_hands ⟨"4C 6H 7D 8D 5H", "2S 4S 5S 6S 7S"⟩}
  }
  {
    description ⇐ "both hands have a flush, tie goes to high card, down to the last one if necessary"
    Test ⇐ {𝕊 ·: ⟨"2H 7H 8H 9H 6H"⟩ assert.ShouldEqual Best_hands ⟨"2H 7H 8H 9H 6H", "3S 5S 6S 7S 8S"⟩}
  }
  {
    description ⇐ "full house beats a flush"
    Test ⇐ {𝕊 ·: ⟨"4S 5H 4C 5D 4H"⟩ assert.ShouldEqual Best_hands ⟨"3H 6H 7H 8H 5H", "4S 5H 4C 5D 4H"⟩}
  }
  {
    description ⇐ "both hands have a full house, tie goes to highest-ranked triplet"
    Test ⇐ {𝕊 ·: ⟨"5H 5S 5D 8S 8D"⟩ assert.ShouldEqual Best_hands ⟨"4H 4S 4D 9S 9D", "5H 5S 5D 8S 8D"⟩}
  }
  {
    description ⇐ "with multiple decks, both hands have a full house with the same triplet, tie goes to the pair"
    Test ⇐ {𝕊 ·: ⟨"5H 5S 5D 9S 9D"⟩ assert.ShouldEqual Best_hands ⟨"5H 5S 5D 9S 9D", "5H 5S 5D 8S 8D"⟩}
  }
  {
    description ⇐ "four of a kind beats a full house"
    Test ⇐ {𝕊 ·: ⟨"3S 3H 2S 3D 3C"⟩ assert.ShouldEqual Best_hands ⟨"4S 5H 4D 5D 4H", "3S 3H 2S 3D 3C"⟩}
  }
  {
    description ⇐ "both hands have four of a kind, tie goes to high quad"
    Test ⇐ {𝕊 ·: ⟨"4S 5H 5S 5D 5C"⟩ assert.ShouldEqual Best_hands ⟨"2S 2H 2C 8D 2D", "4S 5H 5S 5D 5C"⟩}
  }
  {
    description ⇐ "with multiple decks, both hands with identical four of a kind, tie determined by kicker"
    Test ⇐ {𝕊 ·: ⟨"3S 3H 4S 3D 3C"⟩ assert.ShouldEqual Best_hands ⟨"3S 3H 2S 3D 3C", "3S 3H 4S 3D 3C"⟩}
  }
  {
    description ⇐ "straight flush beats four of a kind"
    Test ⇐ {𝕊 ·: ⟨"7S 8S 9S 6S 10S"⟩ assert.ShouldEqual Best_hands ⟨"4S 5H 5S 5D 5C", "7S 8S 9S 6S 10S"⟩}
  }
  {
    description ⇐ "aces can end a straight flush (10 J Q K A)"
    Test ⇐ {𝕊 ·: ⟨"10C JC QC KC AC"⟩ assert.ShouldEqual Best_hands ⟨"KC AH AS AD AC", "10C JC QC KC AC"⟩}
  }
  {
    description ⇐ "aces can start a straight flush (A 2 3 4 5)"
    Test ⇐ {𝕊 ·: ⟨"4H AH 3H 2H 5H"⟩ assert.ShouldEqual Best_hands ⟨"KS AH AS AD AC", "4H AH 3H 2H 5H"⟩}
  }
  {
    description ⇐ "aces cannot be in the middle of a straight flush (Q K A 2 3)"
    Test ⇐ {𝕊 ·: ⟨"2C AC QC 10C KC"⟩ assert.ShouldEqual Best_hands ⟨"2C AC QC 10C KC", "QH KH AH 2H 3H"⟩}
  }
  {
    description ⇐ "both hands have a straight flush, tie goes to highest-ranked card"
    Test ⇐ {𝕊 ·: ⟨"5S 7S 8S 9S 6S"⟩ assert.ShouldEqual Best_hands ⟨"4H 6H 7H 8H 5H", "5S 7S 8S 9S 6S"⟩}
  }
  {
    description ⇐ "even though an ace is usually high, a 5-high straight flush is the lowest-scoring straight flush"
    Test ⇐ {𝕊 ·: ⟨"2H 3H 4H 5H 6H"⟩ assert.ShouldEqual Best_hands ⟨"2H 3H 4H 5H 6H", "4D AD 3D 2D 5D"⟩}
  }
⟩
