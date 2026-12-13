; LeetCode 637. Average of Levels in Binary Tree
; double *averageOfLevels(struct TreeNode *root, int *returnSize)
;
; 层序 BFS，每层累加后除以个数。

default rel

section .bss
align 8
q637:  resq 10005
avg637: resq 10005

section .text

global averageOfLevels
averageOfLevels:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12, rsi
    mov     qword [q637], rdi
    xor     r13d, r13d            ; 队首
    mov     r14d, 1               ; 队尾
    xor     r15d, r15d            ; 层数

.level:
    cmp     r13d, r14d
    jge     .done
    mov     ebx, r14d             ; 本层末尾快照
    xor     r8d, r8d              ; sum
    xor     r9d, r9d              ; cnt
.sumb:
    cmp     r13d, ebx
    jge     .sumd
    mov     rax, [q637 + r13*8]
    inc     r13d
    movsxd  rcx, dword [rax]
    add     r8, rcx
    inc     r9d
    mov     rcx, [rax + 8]
    test    rcx, rcx
    jz      .nr
    mov     [q637 + r14*8], rcx
    inc     r14d
.nr:
    mov     rcx, [rax + 16]
    test    rcx, rcx
    jz      .sumb
    mov     [q637 + r14*8], rcx
    inc     r14d
    jmp     .sumb
.sumd:
    mov     [rsp + 0], r8
    cvtsi2sd xmm0, qword [rsp + 0]
    cvtsi2sd xmm1, r9d
    divsd   xmm0, xmm1
    mov     rax, r15
    movsd   [avg637 + rax*8], xmm0
    inc     r15d
    jmp     .level
.done:
    mov     [r12], r15d
    lea     rax, [avg637]

    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits