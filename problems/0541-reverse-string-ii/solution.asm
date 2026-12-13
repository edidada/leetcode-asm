; LeetCode 541. Reverse String II
; char *reverseStr(char *s, int k)
;
; 每 2k 一段，逆转每段的前 k 个字符（不足 k 个则全部逆转）。

default rel

section .text

global reverseStr
reverseStr:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    xor     r14d, r14d
.slen:
    cmp     byte [r12 + r14], 0
    je      .slend
    inc     r14d
    jmp     .slen
.slend:
    xor     ebp, ebp
.block:
    cmp     ebp, r14d
    jge     .done
    mov     r8d, ebp                 ; left
    lea     r9d, [rbp + r13]
    dec     r9d                      ; right = i + k - 1
    cmp     r9d, r14d
    jl      .rok
    mov     r9d, r14d
    dec     r9d
.rok:
.swap:
    cmp     r8d, r9d
    jge     .swd
    movsxd  rax, r8d
    movsxd  rcx, r9d
    mov     dl, [r12 + rax]
    mov     r10b, [r12 + rcx]
    mov     [r12 + rax], r10b
    mov     [r12 + rcx], dl
    inc     r8d
    dec     r9d
    jmp     .swap
.swd:
    mov     eax, r13d
    add     eax, eax
    add     ebp, eax
    jmp     .block
.done:
    mov     rax, r12
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret