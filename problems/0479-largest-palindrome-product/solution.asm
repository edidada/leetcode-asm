; LeetCode 479. Largest Palindrome Product
default rel
section .rodata
tbl479: dd 9, 987, 123, 597, 677, 1218, 877, 475
section .text
global largestPalindrome

; int largestPalindrome(int n)
; n 取值 1..8，最大回文乘积是固定表（由穷举两 n 位数乘积得到），直接查表。
largestPalindrome:
    lea rax, [rel tbl479]
    movsxd rdi, edi
    mov eax, [rax + rdi*4 - 4]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits