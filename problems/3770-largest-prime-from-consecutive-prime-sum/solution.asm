; LeetCode 3770. Largest Prime from Consecutive Prime Sum
; int largestPrime(int n)
; 埃氏筛出 [0, n] 的素数，再从 2 起累加连续素数和，
; 只要累加和本身也是素数就更新答案，和超过 n 就停止。
;
; System V AMD64 ABI: edi = n

default rel

section .bss
align 8
sieve:      resb 500005

section .text
global largestPrime
largestPrime:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; n
    lea     r13, [rel sieve]
    xor     eax, eax
.clear:
    cmp     eax, r12d
    jg      .clear_done
    mov     byte [r13 + rax], 1
    inc     eax
    jmp     .clear
.clear_done:
    mov     byte [r13], 0
    cmp     r12d, 1
    jl      .zero
    mov     byte [r13 + 1], 0

    mov     ecx, 2
.mark:
    mov     eax, ecx
    imul    eax, ecx
    cmp     eax, r12d
    jg      .sum_prep
    movsxd  rdx, eax
    cmp     byte [r13 + rdx], 0
    je      .mark_next
.step:
    cmp     edx, r12d
    jg      .mark_next
    mov     byte [r13 + rdx], 0
    add     edx, ecx
    jmp     .step
.mark_next:
    inc     ecx
    jmp     .mark

.sum_prep:
    xor     r14d, r14d              ; 连续素数和
    xor     r15d, r15d              ; 答案
    mov     ecx, 2
.csum:
    cmp     ecx, r12d
    jg      .fin
    movsxd  rdx, ecx
    cmp     byte [r13 + rdx], 0
    je      .cnext
    add     r14d, ecx
    cmp     r14d, r12d
    jg      .fin
    movsxd  rdx, r14d
    cmp     byte [r13 + rdx], 0
    je      .cnext
    mov     r15d, r14d
.cnext:
    inc     ecx
    jmp     .csum

.fin:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.zero:
    xor     eax, eax
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits