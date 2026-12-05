; LeetCode 70. Climbing Stairs
; int climbStairs(int n)
; 斐波那契数列迭代：f(1) = 1, f(2) = 2。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global climbStairs
climbStairs:
    mov     eax, 1                  ; f(n-2)
    mov     edx, 1                  ; f(n-1)
    mov     ecx, edi
    dec     ecx
    jle     .done

.loop:
    lea     r8d, [rax + rdx]
    mov     eax, edx
    mov     edx, r8d
    dec     ecx
    jnz     .loop

.done:
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
