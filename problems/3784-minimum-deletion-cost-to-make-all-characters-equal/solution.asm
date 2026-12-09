; LeetCode 3784. Minimum Deletion Cost to Make All Characters Equal
; long long minCost(char *s, int *cost, int costSize)
; 保留某一种字符、删掉其余；答案 = 总代价 - 各字符代价之和的最大值。
;
; System V AMD64 ABI: rdi = s, rsi = cost, edx = costSize

default rel

section .bss
align 8
char_cost:  resq 26

section .text
global minCost
minCost:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r13, rsi                ; cost
    mov     r14d, edx               ; n
    lea     r15, [rel char_cost]
    xor     ecx, ecx
.clr:
    cmp     ecx, 26
    jge     .sum_prep
    mov     qword [r15 + rcx*8], 0
    inc     ecx
    jmp     .clr

.sum_prep:
    xor     r8, r8                  ; 总代价
    xor     ecx, ecx
.sum:
    cmp     ecx, r14d
    jge     .best_prep
    movsxd  rax, dword [r13 + rcx*4]
    add     r8, rax
    movzx   edx, byte [r12 + rcx]
    sub     edx, 97
    movsxd  rdx, edx
    add     qword [r15 + rdx*8], rax
    inc     ecx
    jmp     .sum

.best_prep:
    xor     r9, r9                  ; 最大分组代价
    xor     ecx, ecx
.best:
    cmp     ecx, 26
    jge     .fin
    mov     rax, [r15 + rcx*8]
    cmp     rax, r9
    jle     .bnext
    mov     r9, rax
.bnext:
    inc     ecx
    jmp     .best
.fin:
    mov     rax, r8
    sub     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits