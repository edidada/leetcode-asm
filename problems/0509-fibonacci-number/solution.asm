; LeetCode 509. Fibonacci Number
; int fib(int n)

default rel

section .text

global fib
fib:
    cmp     edi, 2
    jl      .small
    xor     eax, eax                 ; a = F(0)
    mov     ecx, 1                   ; b = F(1)
    mov     edx, 2                   ; i
.loop:
    mov     r8d, eax
    add     r8d, ecx
    mov     eax, ecx
    mov     ecx, r8d
    inc     edx
    cmp     edx, edi
    jle     .loop
    mov     eax, ecx
    ret
.small:
    mov     eax, edi
    ret