; LeetCode 3870. Count Commas in Range
; int countCommas(int n)
; 千位分隔符每三位一个，所以 10^3 及以上的每个数至少多一个逗号：
; 第 k 层贡献为区间 [10^(3k), n] 内的个数。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global countCommas
countCommas:
    movsxd  rdi, edi
    xor     eax, eax
    mov     r8, 1000
.layer:
    cmp     r8, rdi
    jg      .done
    mov     r9, rdi
    sub     r9, r8
    lea     rax, [rax + r9 + 1]
    imul    r8, r8, 1000
    jmp     .layer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits