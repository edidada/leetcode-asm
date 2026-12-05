; LeetCode 3099. Harshad Number
; int sumOfTheDigitsOfHarshadNumber(int x)
; 计算 x 的各位数字之和。若 x 能被该和整除，返回数字和，否则返回 -1。
;
; System V AMD64 ABI: edi = x, 返回值 eax

default rel

section .text
global sumOfTheDigitsOfHarshadNumber
sumOfTheDigitsOfHarshadNumber:
    mov     eax, edi
    xor     ecx, ecx                ; digit sum
    mov     r8d, 10
.digit_loop:
    test    eax, eax
    jz      .check
    xor     edx, edx
    div     r8d                     ; eax = quotient, edx = digit
    add     ecx, edx
    jmp     .digit_loop

.check:
    mov     eax, edi
    xor     edx, edx
    div     ecx                     ; edx = x % sum
    test    edx, edx
    jnz     .not_harshad
    mov     eax, ecx
    ret

.not_harshad:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
