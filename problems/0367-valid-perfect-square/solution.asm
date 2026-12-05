; LeetCode 367. Valid Perfect Square
; bool isPerfectSquare(int num)
; 二分查找，平方使用 64 位避免溢出。
;
; System V AMD64 ABI: edi = num, 返回值 al

default rel

section .text
global isPerfectSquare
isPerfectSquare:
    xor     r8d, r8d                ; lo = 0
    mov     r9d, edi                ; hi = num
    mov     edx, edi                ; num (zero-extended)

.loop:
    cmp     r8, r9
    jg      .false
    lea     r10, [r8 + r9]
    shr     r10, 1
    mov     r11, r10
    imul    r11, r10
    cmp     r11, rdx
    je      .true
    jl      .go_right
    lea     r9, [r10 - 1]
    jmp     .loop

.go_right:
    lea     r8, [r10 + 1]
    jmp     .loop

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
