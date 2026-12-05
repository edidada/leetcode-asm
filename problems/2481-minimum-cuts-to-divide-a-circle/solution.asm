; LeetCode 2481. Minimum Cuts to Divide a Circle
; int numberOfCuts(int n)
; n == 1 时无需切割返回 0，其余情况 n 等分需要 n 刀。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global numberOfCuts
numberOfCuts:
    mov     eax, edi
    cmp     edi, 1
    jne     .done
    xor     eax, eax
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
