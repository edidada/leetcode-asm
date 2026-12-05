; LeetCode 2549. Count Distinct Numbers on Board
; int distinctIntegers(int n)
; n == 1 时只有 1；否则最终桌面上会出现 1..n-1，共 n-1 个数。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global distinctIntegers
distinctIntegers:
    mov     eax, edi
    cmp     edi, 1
    jne     .other
    mov     eax, 1
    ret
.other:
    dec     eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
