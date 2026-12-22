⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Create, Add, Subtract, Equal⟩ ← •Import "clock.bqn"

suite ⇐ ⟨
  {
    description ⇐ "create: on the hour"
    Test ⇐ {𝕊 ·: "08:00" assert.ShouldEqual Create 8‿0}
  }
  {
    description ⇐ "create: past the hour"
    Test ⇐ {𝕊 ·: "11:09" assert.ShouldEqual Create 11‿9}
  }
  {
    description ⇐ "create: midnight is zero hours"
    Test ⇐ {𝕊 ·: "00:00" assert.ShouldEqual Create 24‿0}
  }
  {
    description ⇐ "create: hour rolls over"
    Test ⇐ {𝕊 ·: "01:00" assert.ShouldEqual Create 25‿0}
  }
  {
    description ⇐ "create: hour rolls over continuously"
    Test ⇐ {𝕊 ·: "04:00" assert.ShouldEqual Create 100‿0}
  }
  {
    description ⇐ "create: sixty minutes is next hour"
    Test ⇐ {𝕊 ·: "02:00" assert.ShouldEqual Create 1‿60}
  }
  {
    description ⇐ "create: minutes roll over"
    Test ⇐ {𝕊 ·: "02:40" assert.ShouldEqual Create 0‿160}
  }
  {
    description ⇐ "create: minutes roll over continuously"
    Test ⇐ {𝕊 ·: "04:43" assert.ShouldEqual Create 0‿1723}
  }
  {
    description ⇐ "create: hour and minutes roll over"
    Test ⇐ {𝕊 ·: "03:40" assert.ShouldEqual Create 25‿160}
  }
  {
    description ⇐ "create: hour and minutes roll over continuously"
    Test ⇐ {𝕊 ·: "11:01" assert.ShouldEqual Create 201‿3001}
  }
  {
    description ⇐ "create: hour and minutes roll over to exactly midnight"
    Test ⇐ {𝕊 ·: "00:00" assert.ShouldEqual Create 72‿8640}
  }
  {
    description ⇐ "create: negative hour"
    Test ⇐ {𝕊 ·: "23:15" assert.ShouldEqual Create ¯1‿15}
  }
  {
    description ⇐ "create: negative hour rolls over"
    Test ⇐ {𝕊 ·: "23:00" assert.ShouldEqual Create ¯25‿0}
  }
  {
    description ⇐ "create: negative hour rolls over continuously"
    Test ⇐ {𝕊 ·: "05:00" assert.ShouldEqual Create ¯91‿0}
  }
  {
    description ⇐ "create: negative minutes"
    Test ⇐ {𝕊 ·: "00:20" assert.ShouldEqual Create 1‿¯40}
  }
  {
    description ⇐ "create: negative minutes roll over"
    Test ⇐ {𝕊 ·: "22:20" assert.ShouldEqual Create 1‿¯160}
  }
  {
    description ⇐ "create: negative minutes roll over continuously"
    Test ⇐ {𝕊 ·: "16:40" assert.ShouldEqual Create 1‿¯4820}
  }
  {
    description ⇐ "create: negative sixty minutes is previous hour"
    Test ⇐ {𝕊 ·: "01:00" assert.ShouldEqual Create 2‿¯60}
  }
  {
    description ⇐ "create: negative hour and minutes both roll over"
    Test ⇐ {𝕊 ·: "20:20" assert.ShouldEqual Create ¯25‿¯160}
  }
  {
    description ⇐ "create: negative hour and minutes both roll over continuously"
    Test ⇐ {𝕊 ·: "22:10" assert.ShouldEqual Create ¯121‿¯5810}
  }
  {
    description ⇐ "add: add minutes"
    Test ⇐ {𝕊 ·: "10:03" assert.ShouldEqual 10‿0 Add 3}
  }
  {
    description ⇐ "add: add no minutes"
    Test ⇐ {𝕊 ·: "06:41" assert.ShouldEqual 6‿41 Add 0}
  }
  {
    description ⇐ "add: add to next hour"
    Test ⇐ {𝕊 ·: "01:25" assert.ShouldEqual 0‿45 Add 40}
  }
  {
    description ⇐ "add: add more than one hour"
    Test ⇐ {𝕊 ·: "11:01" assert.ShouldEqual 10‿0 Add 61}
  }
  {
    description ⇐ "add: add more than two hours with carry"
    Test ⇐ {𝕊 ·: "03:25" assert.ShouldEqual 0‿45 Add 160}
  }
  {
    description ⇐ "add: add across midnight"
    Test ⇐ {𝕊 ·: "00:01" assert.ShouldEqual 23‿59 Add 2}
  }
  {
    description ⇐ "add: add more than one day (1500 min = 25 hrs)"
    Test ⇐ {𝕊 ·: "06:32" assert.ShouldEqual 5‿32 Add 1500}
  }
  {
    description ⇐ "add: add more than two days"
    Test ⇐ {𝕊 ·: "11:21" assert.ShouldEqual 1‿1 Add 3500}
  }
  {
    description ⇐ "subtract: subtract minutes"
    Test ⇐ {𝕊 ·: "10:00" assert.ShouldEqual 10‿3 Subtract 3}
  }
  {
    description ⇐ "subtract: subtract to previous hour"
    Test ⇐ {𝕊 ·: "09:33" assert.ShouldEqual 10‿3 Subtract 30}
  }
  {
    description ⇐ "subtract: subtract more than an hour"
    Test ⇐ {𝕊 ·: "08:53" assert.ShouldEqual 10‿3 Subtract 70}
  }
  {
    description ⇐ "subtract: subtract across midnight"
    Test ⇐ {𝕊 ·: "23:59" assert.ShouldEqual 0‿3 Subtract 4}
  }
  {
    description ⇐ "subtract: subtract more than two hours"
    Test ⇐ {𝕊 ·: "21:20" assert.ShouldEqual 0‿0 Subtract 160}
  }
  {
    description ⇐ "subtract: subtract more than two hours with borrow"
    Test ⇐ {𝕊 ·: "03:35" assert.ShouldEqual 6‿15 Subtract 160}
  }
  {
    description ⇐ "subtract: subtract more than one day (1500 min = 25 hrs)"
    Test ⇐ {𝕊 ·: "04:32" assert.ShouldEqual 5‿32 Subtract 1500}
  }
  {
    description ⇐ "subtract: subtract more than two days"
    Test ⇐ {𝕊 ·: "00:20" assert.ShouldEqual 2‿20 Subtract 3000}
  }
  {
    description ⇐ "equal: clocks with same time"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 15‿37 Equal 15‿37}
  }
  {
    description ⇐ "equal: clocks a minute apart"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 15‿36 Equal 15‿37}
  }
  {
    description ⇐ "equal: clocks an hour apart"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 14‿37 Equal 15‿37}
  }
  {
    description ⇐ "equal: clocks with hour overflow"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 10‿37 Equal 34‿37}
  }
  {
    description ⇐ "equal: clocks with hour overflow by several days"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 3‿11 Equal 99‿11}
  }
  {
    description ⇐ "equal: clocks with negative hour"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 22‿40 Equal ¯2‿40}
  }
  {
    description ⇐ "equal: clocks with negative hour that wraps"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 17‿3 Equal ¯31‿3}
  }
  {
    description ⇐ "equal: clocks with negative hour that wraps multiple times"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 13‿49 Equal ¯83‿49}
  }
  {
    description ⇐ "equal: clocks with minute overflow"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 0‿1 Equal 0‿1441}
  }
  {
    description ⇐ "equal: clocks with minute overflow by several days"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 2‿2 Equal 2‿4322}
  }
  {
    description ⇐ "equal: clocks with negative minute"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 2‿40 Equal 3‿¯20}
  }
  {
    description ⇐ "equal: clocks with negative minute that wraps"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 4‿10 Equal 5‿¯1490}
  }
  {
    description ⇐ "equal: clocks with negative minute that wraps multiple times"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 6‿15 Equal 6‿¯4305}
  }
  {
    description ⇐ "equal: clocks with negative hours and minutes"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 7‿32 Equal ¯12‿¯268}
  }
  {
    description ⇐ "equal: clocks with negative hours and minutes that wrap"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 18‿7 Equal ¯54‿¯11513}
  }
  {
    description ⇐ "equal: full clock and zeroed clock"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 24‿0 Equal 0‿0}
  }
⟩
