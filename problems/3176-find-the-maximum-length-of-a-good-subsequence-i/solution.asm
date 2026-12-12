; LeetCode 3176. Find the Maximum Length of a Good Subsequence I
; int maximumLength(int* nums, int numsSize, int k)
;
default rel

section .bss
align 4
dp6:    resd 13100

section .text
global maximumLength
maximumLength:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, esi
    mov     r13d, edx
    lea     rbx, [rel dp6]
    mov     r15d, 1
    xor     r8d, r8d
.il:
    cmp     r8d, r12d
    jge     .id
    movsxd  rax, r8d
    mov     r11d, [rdi + rax*4]
    xor     r9d, r9d
.tl:
    cmp     r9d, r13d
    jg      .td
    mov     r14d, 1
    xor     r10d, r10d
.pl:
    cmp     r10d, r8d
    jge     .pd
    movsxd  rax, r10d
    mov     eax, [rdi + rax*4]
    xor     edx, edx
    cmp     eax, r11d
    sete    dl
    xor     edx, 1
    cmp     r9d, edx
    jl      .pn
    mov     esi, r10d
    imul    esi, 26
    add     esi, r9d
    sub     esi, edx
    movsxd  rsi, esi
    mov     eax, [rbx + rsi*4]
    inc     eax
    cmp     eax, r14d
    jle     .pn
    mov     r14d, eax
.pn:
    inc     r10d
    jmp     .pl
.pd:
    mov     esi, r8d
    imul    esi, 26
    add     esi, r9d
    movsxd  rsi, esi
    mov     [rbx + rsi*4], r14d
    cmp     r14d, r15d
    jle     .tn
    mov     r15d, r14d
.tn:
    inc     r9d
    jmp     .tl
.td:
    inc     r8d
    jmp     .il
.id:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
