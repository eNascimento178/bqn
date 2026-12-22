⟨Largest_product⟩ ← •Import "largest_series_product.bqn"

"finds the largest product if span equals length"          ! 18 ≡ "29" Largest_product 2
"can find the largest product of 2 with numbers in order"  ! 72 ≡ "0123456789" Largest_product 2
"can find the largest product of 2"                        ! 48 ≡ "576802143" Largest_product 2
"can find the largest product of 3 with numbers in order"  ! 504 ≡ "0123456789" Largest_product 3
"can find the largest product of 3"                        ! 270 ≡ "1027839564" Largest_product 3
"can find the largest product of 5 with numbers in order"  ! 15120 ≡ "0123456789" Largest_product 5
"can get the largest product of a big number"              ! 23520 ≡ "73167176531330624919225119674426574742355349194934" Largest_product 6
"reports zero if the only digits are zero"                 ! 0 ≡ "0000" Largest_product 2
"reports zero if all spans include zero"                   ! 0 ≡ "99099" Largest_product 3
"rejects span longer than string length"                   ! "123" 0∘Largest_product⎊1 4
"reports 1 for empty string and empty product (0 span)"    ! 1 ≡ "" Largest_product 0
"reports 1 for nonempty string and empty product (0 span)" ! 1 ≡ "123" Largest_product 0
"rejects empty string and nonzero span"                    ! "" 0∘Largest_product⎊1 1
"rejects invalid character in digits"                      ! "1234a5" 0∘Largest_product⎊1 2
"rejects negative span"                                    ! "12345" 0∘Largest_product⎊1 ¯1

•Out "All tests passed"
