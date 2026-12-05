; LeetCode 69. Sqrt(x)
; int mySqrt(int x)
; 二分查找最大的 r，使得 r*r <= x；乘法使用 64 位避免溢出。
;
; System V AMD64 ABI: edi = x, 返回值 eax

default rel

section .text
global mySqrt
mySqrt:
    xor     r8d, r8d                ; lo = 0
    mov     r9d, edi                ; hi = x
    mov     edx, edi                ; x (zero-extended)
    xor     eax, eax                ; answer

.loop:
    cmp     r8, r9
    jg      .done
    lea     r10, [r8 + r9]
    shr     r10, 1                  ; mid
    mov     r11, r10
    imul    r11, r10                ; mid * mid
    cmp     r11, rdx
    jg      .too_big
    mov     rax, r10
    lea     r8, [r10 + 1]
    jmp     .loop

.too_big:
    lea     r9, [r10 - 1]
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
