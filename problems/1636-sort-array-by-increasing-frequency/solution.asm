; LeetCode 1636. Sort Array by Increasing Frequency
; int* frequencySort(int* nums, int numsSize, int* returnSize)
;
; 值域 -100..100，先统计频次，再按 (频次升序, 数值降序) 输出。

section .bss
cnt36: resd 205
out36: resd 105

section .text
global frequencySort
frequencySort:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi
    mov     [rdx], esi               ; returnSize = n
    lea     r13, [rel cnt36]
    lea     r14, [rel out36]
    xor     ecx, ecx
.z:
    cmp     ecx, 201
    jge     .zd
    movsxd  rax, ecx
    mov     dword [r13 + rax*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     ecx, ecx
.c:
    cmp     ecx, r12d
    jge     .cd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    add     eax, 100
    cdqe
    inc     dword [r13 + rax*4]
    inc     ecx
    jmp     .c
.cd:
    xor     r15d, r15d               ; 输出位置
    mov     r8d, 1                   ; 目标频次
.f:
    cmp     r8d, r12d
    jg      .fd
    mov     r9d, 100                 ; 数值从大到小
.v:
    cmp     r9d, -100
    jl      .vd
    mov     eax, r9d
    add     eax, 100
    cdqe
    cmp     [r13 + rax*4], r8d
    jne     .vn
    mov     r10d, r8d                ; 输出 freq 份
.rep:
    movsxd  rdx, r15d
    mov     [r14 + rdx*4], r9d
    inc     r15d
    dec     r10d
    jnz     .rep
.vn:
    dec     r9d
    jmp     .v
.vd:
    inc     r8d
    jmp     .f
.fd:
    mov     rax, r14
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
