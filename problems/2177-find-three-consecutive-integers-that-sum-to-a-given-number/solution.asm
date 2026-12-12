; LeetCode 2177. Find Three Consecutive Integers That Sum to a Given Number
; long long *sumOfThree(long long num, int *returnSize)
; 三个连续整数之和是中间数的 3 倍，所以 num % 3 == 0 时解为 [q-1, q, q+1]，否则为空。
;
; System V AMD64 ABI: rdi = num, rsi = returnSize

default rel

section .bss
align 8
s3_out:  resq 3

section .text
global sumOfThree
sumOfThree:
    mov     rax, rdi
    cqo
    mov     rcx, 3
    idiv    rcx                     ; rax = 商, rdx = 余数
    test    rdx, rdx
    jnz     .empty
    lea     rcx, [rel s3_out]
    lea     rdx, [rax - 1]
    mov     [rcx], rdx
    mov     [rcx + 8], rax
    lea     rdx, [rax + 1]
    mov     [rcx + 16], rdx
    mov     dword [rsi], 3
    mov     rax, rcx
    ret
.empty:
    mov     dword [rsi], 0
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits