⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Recite⟩ ← •Import "twelve_days.bqn"

suite ⇐ ⟨
  {
    description ⇐ "first day a partridge in a pear tree"
    Test ⇐ {𝕊 ·: ⟨"On the first day of Christmas my true love gave to me: a Partridge in a Pear Tree."⟩ assert.ShouldEqual 1 Recite 1}
  }
  {
    description ⇐ "second day two turtle doves"
    Test ⇐ {𝕊 ·: ⟨"On the second day of Christmas my true love gave to me: two Turtle Doves, and a Partridge in a Pear Tree."⟩ assert.ShouldEqual 2 Recite 2}
  }
  {
    description ⇐ "third day three french hens"
    Test ⇐ {𝕊 ·: ⟨"On the third day of Christmas my true love gave to me: three French Hens, two Turtle Doves, and a Partridge in a Pear Tree."⟩ assert.ShouldEqual 3 Recite 3}
  }
  {
    description ⇐ "fourth day four calling birds"
    Test ⇐ {𝕊 ·: ⟨"On the fourth day of Christmas my true love gave to me: four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree."⟩ assert.ShouldEqual 4 Recite 4}
  }
  {
    description ⇐ "fifth day five gold rings"
    Test ⇐ {𝕊 ·: ⟨"On the fifth day of Christmas my true love gave to me: five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree."⟩ assert.ShouldEqual 5 Recite 5}
  }
  {
    description ⇐ "sixth day six geese-a-laying"
    Test ⇐ {𝕊 ·: ⟨"On the sixth day of Christmas my true love gave to me: six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree."⟩ assert.ShouldEqual 6 Recite 6}
  }
  {
    description ⇐ "seventh day seven swans-a-swimming"
    Test ⇐ {𝕊 ·: ⟨"On the seventh day of Christmas my true love gave to me: seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree."⟩ assert.ShouldEqual 7 Recite 7}
  }
  {
    description ⇐ "eighth day eight maids-a-milking"
    Test ⇐ {𝕊 ·: ⟨"On the eighth day of Christmas my true love gave to me: eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree."⟩ assert.ShouldEqual 8 Recite 8}
  }
  {
    description ⇐ "ninth day nine ladies dancing"
    Test ⇐ {𝕊 ·: ⟨"On the ninth day of Christmas my true love gave to me: nine Ladies Dancing, eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree."⟩ assert.ShouldEqual 9 Recite 9}
  }
  {
    description ⇐ "tenth day ten lords-a-leaping"
    Test ⇐ {𝕊 ·: ⟨"On the tenth day of Christmas my true love gave to me: ten Lords-a-Leaping, nine Ladies Dancing, eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree."⟩ assert.ShouldEqual 10 Recite 10}
  }
  {
    description ⇐ "eleventh day eleven pipers piping"
    Test ⇐ {𝕊 ·: ⟨"On the eleventh day of Christmas my true love gave to me: eleven Pipers Piping, ten Lords-a-Leaping, nine Ladies Dancing, eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree."⟩ assert.ShouldEqual 11 Recite 11}
  }
  {
    description ⇐ "twelfth day twelve drummers drumming"
    Test ⇐ {𝕊 ·: ⟨"On the twelfth day of Christmas my true love gave to me: twelve Drummers Drumming, eleven Pipers Piping, ten Lords-a-Leaping, nine Ladies Dancing, eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree."⟩ assert.ShouldEqual 12 Recite 12}
  }
  {
    description ⇐ "recites first three verses of the song"
    Test ⇐ {𝕊 ·: ⟨"On the first day of Christmas my true love gave to me: a Partridge in a Pear Tree.", "On the second day of Christmas my true love gave to me: two Turtle Doves, and a Partridge in a Pear Tree.", "On the third day of Christmas my true love gave to me: three French Hens, two Turtle Doves, and a Partridge in a Pear Tree."⟩ assert.ShouldEqual 1 Recite 3}
  }
  {
    description ⇐ "recites three verses from the middle of the song"
    Test ⇐ {𝕊 ·: ⟨"On the fourth day of Christmas my true love gave to me: four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree.", "On the fifth day of Christmas my true love gave to me: five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree.", "On the sixth day of Christmas my true love gave to me: six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree."⟩ assert.ShouldEqual 4 Recite 6}
  }
  {
    description ⇐ "recites the whole song"
    Test ⇐ {𝕊 ·: ⟨"On the first day of Christmas my true love gave to me: a Partridge in a Pear Tree.", "On the second day of Christmas my true love gave to me: two Turtle Doves, and a Partridge in a Pear Tree.", "On the third day of Christmas my true love gave to me: three French Hens, two Turtle Doves, and a Partridge in a Pear Tree.", "On the fourth day of Christmas my true love gave to me: four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree.", "On the fifth day of Christmas my true love gave to me: five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree.", "On the sixth day of Christmas my true love gave to me: six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree.", "On the seventh day of Christmas my true love gave to me: seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree.", "On the eighth day of Christmas my true love gave to me: eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree.", "On the ninth day of Christmas my true love gave to me: nine Ladies Dancing, eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree.", "On the tenth day of Christmas my true love gave to me: ten Lords-a-Leaping, nine Ladies Dancing, eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree.", "On the eleventh day of Christmas my true love gave to me: eleven Pipers Piping, ten Lords-a-Leaping, nine Ladies Dancing, eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree.", "On the twelfth day of Christmas my true love gave to me: twelve Drummers Drumming, eleven Pipers Piping, ten Lords-a-Leaping, nine Ladies Dancing, eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree."⟩ assert.ShouldEqual 1 Recite 12}
  }
⟩
