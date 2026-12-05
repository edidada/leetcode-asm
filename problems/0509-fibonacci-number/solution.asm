; LeetCode 509. Fibonacci Number
; int fib(int n)
; 迭代计算斐波那契数列。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global fib
fib:
    xor     eax, eax                ; a = F(0)
    mov     edx, 1                  ; b = F(1)
    mov     ecx, edi

.loop:
    test    ecx, ecx
    jz      .done
    lea     r8d, [rax + rdx]
    mov     eax, edx
    mov     edx, r8d
    dec     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
