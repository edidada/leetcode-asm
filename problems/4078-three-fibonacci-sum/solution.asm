; LeetCode 4078. Three Fibonacci Sum
; bool threeFibonacciSum(int n)
; F(k) + F(k+1) + F(k+2) = 2 * F(k+2)，因此 n 为偶数且 n/2 是（下标 >= 2 的）斐波那契数即可。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global threeFibonacciSum
threeFibonacciSum:
    test    edi, 1
    jnz     .no
    mov     eax, edi
    shr     eax, 1                  ; target = n / 2
    test    eax, eax
    jz      .no
    mov     ecx, 1                  ; F(2)
    mov     edx, 2                  ; F(3)
.loop:
    cmp     eax, ecx
    je      .yes
    cmp     eax, edx
    je      .yes
    cmp     edx, eax
    jg      .no
    lea     r8d, [rcx + rdx]
    mov     ecx, edx
    mov     edx, r8d
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits