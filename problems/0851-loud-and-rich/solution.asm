; LeetCode 851. Loud and Rich
; int* loudAndRich(int** richer, int richerSize, int* richerColSize,
;                  int* quiet, int quietSize, int* returnSize)

extern malloc

%define MAXN 1000

section .bss
align 4
ans:  resd MAXN
out:  resd MAXN

section .text
global loudAndRich
loudAndRich:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi           ; richer
    mov     r12d, esi          ; richerSize
    mov     r13, rcx           ; quiet（第 4 个参数）
    mov     r14d, r8d          ; n = quietSize
    mov     r15, r9            ; returnSize（第 6 个参数）

    lea     rdi, [rel ans]
    xor     eax, eax
.id:
    cmp     eax, r14d
    jge     .idd
    mov     [rdi + rax*4], eax
    inc     eax
    jmp     .id
.idd:
    xor     ebp, ebp           ; 松弛轮次
.round:
    cmp     ebp, r14d
    jge     .done
    xor     ecx, ecx
.pair:
    cmp     ecx, r12d
    jge     .rnext
    movsxd  rax, ecx
    mov     rsi, [rbx + rax*8]
    mov     r8d, [rsi]         ; a
    mov     r11d, [rsi + 4]    ; b（下标，需保留）
    lea     r10, [rel ans]
    movsxd  rax, r8d
    mov     r8d, [r10 + rax*4] ; ans[a]
    movsxd  rax, r11d
    mov     r9d, [r10 + rax*4] ; ans[b]
    movsxd  rax, r8d
    mov     edx, [r13 + rax*4] ; quiet[ans[a]]
    movsxd  rax, r9d
    mov     eax, [r13 + rax*4] ; quiet[ans[b]]
    cmp     edx, eax
    jge     .pnext
    movsxd  rax, r11d
    mov     [r10 + rax*4], r8d ; ans[b] = ans[a]
.pnext:
    inc     ecx
    jmp     .pair
.rnext:
    inc     ebp
    jmp     .round
.done:
    lea     rdi, [rel out]
    lea     rsi, [rel ans]
    xor     ecx, ecx
.cp:
    cmp     ecx, r14d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [rsi + rax*4]
    mov     [rdi + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    mov     [r15], r14d
    mov     rax, rdi
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits