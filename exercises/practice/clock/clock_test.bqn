⟨Create, Add, Subtract, Equal⟩ ← •Import "clock.bqn"

"create: on the hour"                                           ! "08:00" ≡ Create 8‿0
"create: past the hour"                                         ! "11:09" ≡ Create 11‿9
"create: midnight is zero hours"                                ! "00:00" ≡ Create 24‿0
"create: hour rolls over"                                       ! "01:00" ≡ Create 25‿0
"create: hour rolls over continuously"                          ! "04:00" ≡ Create 100‿0
"create: sixty minutes is next hour"                            ! "02:00" ≡ Create 1‿60
"create: minutes roll over"                                     ! "02:40" ≡ Create 0‿160
"create: minutes roll over continuously"                        ! "04:43" ≡ Create 0‿1723
"create: hour and minutes roll over"                            ! "03:40" ≡ Create 25‿160
"create: hour and minutes roll over continuously"               ! "11:01" ≡ Create 201‿3001
"create: hour and minutes roll over to exactly midnight"        ! "00:00" ≡ Create 72‿8640
"create: negative hour"                                         ! "23:15" ≡ Create ¯1‿15
"create: negative hour rolls over"                              ! "23:00" ≡ Create ¯25‿0
"create: negative hour rolls over continuously"                 ! "05:00" ≡ Create ¯91‿0
"create: negative minutes"                                      ! "00:20" ≡ Create 1‿¯40
"create: negative minutes roll over"                            ! "22:20" ≡ Create 1‿¯160
"create: negative minutes roll over continuously"               ! "16:40" ≡ Create 1‿¯4820
"create: negative sixty minutes is previous hour"               ! "01:00" ≡ Create 2‿¯60
"create: negative hour and minutes both roll over"              ! "20:20" ≡ Create ¯25‿¯160
"create: negative hour and minutes both roll over continuously" ! "22:10" ≡ Create ¯121‿¯5810
"add: add minutes"                                              ! "10:03" ≡ 10‿0 Add 3
"add: add no minutes"                                           ! "06:41" ≡ 6‿41 Add 0
"add: add to next hour"                                         ! "01:25" ≡ 0‿45 Add 40
"add: add more than one hour"                                   ! "11:01" ≡ 10‿0 Add 61
"add: add more than two hours with carry"                       ! "03:25" ≡ 0‿45 Add 160
"add: add across midnight"                                      ! "00:01" ≡ 23‿59 Add 2
"add: add more than one day (1500 min = 25 hrs)"                ! "06:32" ≡ 5‿32 Add 1500
"add: add more than two days"                                   ! "11:21" ≡ 1‿1 Add 3500
"subtract: subtract minutes"                                    ! "10:00" ≡ 10‿3 Subtract 3
"subtract: subtract to previous hour"                           ! "09:33" ≡ 10‿3 Subtract 30
"subtract: subtract more than an hour"                          ! "08:53" ≡ 10‿3 Subtract 70
"subtract: subtract across midnight"                            ! "23:59" ≡ 0‿3 Subtract 4
"subtract: subtract more than two hours"                        ! "21:20" ≡ 0‿0 Subtract 160
"subtract: subtract more than two hours with borrow"            ! "03:35" ≡ 6‿15 Subtract 160
"subtract: subtract more than one day (1500 min = 25 hrs)"      ! "04:32" ≡ 5‿32 Subtract 1500
"subtract: subtract more than two days"                         ! "00:20" ≡ 2‿20 Subtract 3000
"equal: clocks with same time"                                  ! 1 ≡ 15‿37 Equal 15‿37
"equal: clocks a minute apart"                                  ! 0 ≡ 15‿36 Equal 15‿37
"equal: clocks an hour apart"                                   ! 0 ≡ 14‿37 Equal 15‿37
"equal: clocks with hour overflow"                              ! 1 ≡ 10‿37 Equal 34‿37
"equal: clocks with hour overflow by several days"              ! 1 ≡ 3‿11 Equal 99‿11
"equal: clocks with negative hour"                              ! 1 ≡ 22‿40 Equal ¯2‿40
"equal: clocks with negative hour that wraps"                   ! 1 ≡ 17‿3 Equal ¯31‿3
"equal: clocks with negative hour that wraps multiple times"    ! 1 ≡ 13‿49 Equal ¯83‿49
"equal: clocks with minute overflow"                            ! 1 ≡ 0‿1 Equal 0‿1441
"equal: clocks with minute overflow by several days"            ! 1 ≡ 2‿2 Equal 2‿4322
"equal: clocks with negative minute"                            ! 1 ≡ 2‿40 Equal 3‿¯20
"equal: clocks with negative minute that wraps"                 ! 1 ≡ 4‿10 Equal 5‿¯1490
"equal: clocks with negative minute that wraps multiple times"  ! 1 ≡ 6‿15 Equal 6‿¯4305
"equal: clocks with negative hours and minutes"                 ! 1 ≡ 7‿32 Equal ¯12‿¯268
"equal: clocks with negative hours and minutes that wrap"       ! 1 ≡ 18‿7 Equal ¯54‿¯11513
"equal: full clock and zeroed clock"                            ! 1 ≡ 24‿0 Equal 0‿0

•Out "All tests passed"
