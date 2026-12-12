; LeetCode 3932. Count K-th Roots in a Range
; int countKthRoots(int l, int r, int k)
; k = 1 时区间内所有整数都是 1 次幂；否则从 1 开始枚举底数，累乘 k 次后判断是否落在区间。
;
; System V AMD64 ABI: edi = l, esi = r, edx = k

default rel

section .text
global countKthRoots
countKthRoots:
    push    r12
    push    r13

    movsxd  r8, edi                 ; l
    movsxd  r9, esi                 ; r
    mov     r13d, edx               ; k
    cmp     r13d, 1
    jne     .loop
    mov     rax, r9
    sub     rax, r8
    inc     rax
    jmp     .out
.loop:
    xor     r12d, r12d              ; 计数
    mov     r10d, 1                 ; x
.each:
    movsxd  r11, r10d
    mov     rcx, 1
    xor     edi, edi
.pow:
    cmp     edi, r13d
    jge     .check
    imul    rcx, r11
    jo      .done
    inc     edi
    jmp     .pow
.check:
    cmp     rcx, r9
    jg      .done
    cmp     rcx, r8
    jl      .next
    inc     r12d
.next:
    inc     r10d
    jmp     .each
.done:
    mov     rax, r12
.out:
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits