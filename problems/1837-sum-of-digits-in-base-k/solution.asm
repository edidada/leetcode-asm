; LeetCode 1837. Sum of Digits in Base K
; int sumBase(int n, int k)
; 不断用 n 除以 k，把每次的余数累加，直到 n 变成 0。
;
; System V AMD64 ABI: edi = n, esi = k, 返回值 eax

default rel

section .text
global sumBase
sumBase:
    xor     r8d, r8d                ; 数位和

.loop:
    test    edi, edi
    jz      .done
    mov     eax, edi
    xor     edx, edx
    div     esi                     ; eax = 商, edx = 余数
    add     r8d, edx
    mov     edi, eax
    jmp     .loop

.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
