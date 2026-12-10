; LeetCode 1128. Number of Equivalent Domino Pairs
; int numEquivDominoPairs(int **dominoes, int dominoesSize, int *dominoesColSize)
; 把每块多米诺规范化成 (小数, 大数)，用 10*小+大 作为键计数，答案累加已有的同键数量。
;
; System V AMD64 ABI: rdi = dominoes, esi = n, rdx = colSize

default rel

section .bss
align 4
dp_cnt: resd 100

section .text
global numEquivDominoPairs
numEquivDominoPairs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    lea     rdi, [rel dp_cnt]
    xor     eax, eax
    mov     ecx, 100
    rep     stosd

    xor     r8d, r8d                ; i
    xor     eax, eax                ; 答案
.loop:
    cmp     r8d, r13d
    jge     .done
    movsxd  rdx, r8d
    mov     rdx, [r12 + rdx*8]
    mov     ecx, [rdx]              ; a
    mov     edx, [rdx + 4]          ; b
    mov     esi, ecx
    cmp     ecx, edx
    jle     .ordered
    mov     esi, edx
    mov     edx, ecx
.ordered:
    imul    esi, 10
    add     esi, edx                ; key = lo*10 + hi
    lea     rdi, [rel dp_cnt]
    mov     ecx, [rdi + rsi*4]
    add     eax, ecx
    inc     dword [rdi + rsi*4]
    inc     r8d
    jmp     .loop
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits