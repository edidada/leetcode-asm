; LeetCode 343. Integer Break
; int integerBreak(int n)
; 贪心拆 3。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global integerBreak
integerBreak:
    cmp     edi, 2
    jne     .c3
    mov     eax, 1
    ret
.c3:
    cmp     edi, 3
    jne     .gen
    mov     eax, 2
    ret
.gen:
    mov     eax, edi
    xor     edx, edx
    mov     ecx, 3
    div     ecx
    mov     r8d, edx
    mov     ecx, eax
    cmp     r8d, 1
    jne     .pow_setup
    dec     ecx
.pow_setup:
    mov     eax, 1
.pow:
    cmp     ecx, 0
    jle     .scale
    imul    eax, eax, 3
    dec     ecx
    jmp     .pow
.scale:
    cmp     r8d, 0
    je      .done
    cmp     r8d, 1
    je      .mul4
    imul    eax, eax, 2
    jmp     .done
.mul4:
    imul    eax, eax, 4
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
