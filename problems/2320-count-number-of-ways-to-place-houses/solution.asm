; LeetCode 2320. Count Number of Ways to Place Houses
; int countHousePlacements(int n)
; 街道两侧互相独立。一侧长度为 n 的放置方案数等于
;   f(n) = f(n-1) + f(n-2),  f(1) = 2, f(2) = 3
; 即斐波那契数列的 Fib(n+2)。两侧方案数相乘：
;   answer = f(n) * f(n) mod 1e9+7
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global countHousePlacements
countHousePlacements:
    mov     r8, 1000000007
    mov     rax, 1                      ; a = Fib(1)
    mov     rcx, 1                      ; b = Fib(2)
    xor     edx, edx                    ; i = 0
.loop:
    cmp     edx, edi
    jge     .square
    mov     r9, rax
    add     r9, rcx                     ; a + b
    cmp     r9, r8
    jb      .mod_done
    sub     r9, r8
.mod_done:
    mov     rax, rcx
    mov     rcx, r9
    inc     edx
    jmp     .loop

.square:
    mov     rax, rcx                    ; 一侧方案数
    imul    rax, rcx
    xor     edx, edx
    div     r8
    mov     rax, rdx                    ; 余数
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
