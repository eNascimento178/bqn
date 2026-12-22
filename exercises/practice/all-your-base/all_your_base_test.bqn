⟨Rebase⟩ ← •Import "all_your_base.bqn"

"single bit one to decimal"  ! ⟨1⟩ ≡ Rebase ⟨2, ⟨1⟩, 10⟩
"binary to single decimal"   ! ⟨5⟩ ≡ Rebase ⟨2, 1‿0‿1, 10⟩
"single decimal to binary"   ! 1‿0‿1 ≡ Rebase ⟨10, ⟨5⟩, 2⟩
"binary to multiple decimal" ! 4‿2 ≡ Rebase ⟨2, 1‿0‿1‿0‿1‿0, 10⟩
"decimal to binary"          ! 1‿0‿1‿0‿1‿0 ≡ Rebase ⟨10, 4‿2, 2⟩
"trinary to hexadecimal"     ! 2‿10 ≡ Rebase ⟨3, 1‿1‿2‿0, 16⟩
"hexadecimal to trinary"     ! 1‿1‿2‿0 ≡ Rebase ⟨16, 2‿10, 3⟩
"15-bit integer"             ! 6‿10‿45 ≡ Rebase ⟨97, 3‿46‿60, 73⟩
"empty list"                 ! ⟨0⟩ ≡ Rebase ⟨2, ⟨⟩, 10⟩
"single zero"                ! ⟨0⟩ ≡ Rebase ⟨10, ⟨0⟩, 2⟩
"multiple zeros"             ! ⟨0⟩ ≡ Rebase ⟨10, 0‿0‿0, 2⟩
"leading zeros"              ! 4‿2 ≡ Rebase ⟨7, 0‿6‿0, 10⟩
"input base is one"          ! 0∘Rebase⎊1 ⟨1, ⟨0⟩, 10⟩
"input base is zero"         ! 0∘Rebase⎊1 ⟨0, ⟨⟩, 10⟩
"input base is negative"     ! 0∘Rebase⎊1 ⟨¯2, ⟨1⟩, 10⟩
"negative digit"             ! 0∘Rebase⎊1 ⟨2, 1‿¯1‿1‿0‿1‿0, 10⟩
"invalid positive digit"     ! 0∘Rebase⎊1 ⟨2, 1‿2‿1‿0‿1‿0, 10⟩
"output base is one"         ! 0∘Rebase⎊1 ⟨2, 1‿0‿1‿0‿1‿0, 1⟩
"output base is zero"        ! 0∘Rebase⎊1 ⟨10, ⟨7⟩, 0⟩
"output base is negative"    ! 0∘Rebase⎊1 ⟨2, ⟨1⟩, ¯7⟩
"both bases are negative"    ! 0∘Rebase⎊1 ⟨¯2, ⟨1⟩, ¯7⟩

•Out "All tests passed"
