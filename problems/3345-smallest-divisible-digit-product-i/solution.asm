; LeetCode 3345. Smallest Divisible Digit Product I
; int smallestNumber(int n, int t)
; 从 n 开始逐个尝试，直到某个数的各位数字之积能被 t 整除。
;
; System V AMD64 ABI: edi = n, esi = t, 返回值 eax

default rel

section .text
global smallestNumber
smallestNumber:
.loop:
    mov     eax, edi                ; x
    mov     r8d, 1                  ; product = 1

.digit:
    test    eax, eax
    je      .check
    xor     edx, edx
    mov     ecx, 10
    div     ecx                     ; eax = x / 10, edx = x % 10
    imul    r8d, edx
    jmp     .digit

.check:
    mov     eax, r8d
    xor     edx, edx
    div     esi                     ; edx = product % t
    test    edx, edx
    je      .found
    inc     edi
    jmp     .loop

.found:
    mov     eax, edi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
