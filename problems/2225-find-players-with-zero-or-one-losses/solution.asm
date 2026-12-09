; LeetCode 2225. Find Players With Zero or One Losses
; int **findWinners(int **matches, int matchesSize, int *matchesColSize,
;                   int *returnSize, int **returnColumnSizes)
; 用三个计数数组记录胜场、负场、是否出场，再按编号顺序收集。
;
; System V AMD64 ABI: rdi = matches, esi = size, rdx = colSize,
;                     rcx = returnSize, r8 = returnColumnSizes

default rel
%define PMAX 100001

section .bss
align 4
fw_wins:   resd PMAX
fw_losses: resd PMAX
fw_played: resd PMAX
fw_v1:     resd PMAX
fw_v2:     resd PMAX
fw_cols:   resd PMAX
align 8
fw_ptrs:   resq PMAX

section .text
global findWinners
findWinners:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; matches
    mov     r13d, esi               ; n
    mov     r14, rcx                ; returnSize
    mov     r15, r8                 ; returnColumnSizes

    lea     rdi, [rel fw_wins]
    xor     eax, eax
    mov     ecx, PMAX
    rep     stosd
    lea     rdi, [rel fw_losses]
    mov     ecx, PMAX
    rep     stosd
    lea     rdi, [rel fw_played]
    mov     ecx, PMAX
    rep     stosd

    xor     ecx, ecx
.io:
    cmp     ecx, r13d
    jge     .group
    movsxd  rax, ecx
    mov     rdx, [r12 + rax*8]
    mov     r8d, [rdx]
    mov     r9d, [rdx + 4]
    lea     rdi, [rel fw_wins]
    inc     dword [rdi + r8*4]
    lea     rdi, [rel fw_losses]
    inc     dword [rdi + r9*4]
    lea     rdi, [rel fw_played]
    mov     dword [rdi + r8*4], 1
    mov     dword [rdi + r9*4], 1
    inc     ecx
    jmp     .io

.group:
    xor     ebx, ebx                ; 选手编号
    xor     ebp, ebp                ; 零负场人数
    xor     r10d, r10d              ; 一负场人数
.g:
    cmp     ebx, PMAX
    jge     .fin
    lea     rdi, [rel fw_played]
    cmp     dword [rdi + rbx*4], 0
    je      .gn
    lea     rdi, [rel fw_losses]
    mov     eax, [rdi + rbx*4]
    test    eax, eax
    jz      .g1
    cmp     eax, 1
    jne     .gn
    lea     rdi, [rel fw_v2]
    mov     [rdi + r10*4], ebx
    inc     r10d
    jmp     .gn
.g1:
    lea     rdi, [rel fw_v1]
    mov     [rdi + rbp*4], ebx
    inc     ebp
.gn:
    inc     ebx
    jmp     .g

.fin:
    lea     rsi, [rel fw_ptrs]
    lea     rax, [rel fw_v1]
    mov     [rsi], rax
    lea     rax, [rel fw_v2]
    mov     [rsi + 8], rax
.cols:
    mov     dword [r14], 2
    lea     rdi, [rel fw_cols]
    mov     [rdi], ebp              ; 第一组人数
    mov     [rdi + 4], r10d         ; 第二组人数
.ret:
    lea     rax, [rel fw_cols]
    mov     [r15], rax
    lea     rax, [rel fw_ptrs]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits