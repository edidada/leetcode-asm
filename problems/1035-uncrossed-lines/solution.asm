; LeetCode 1035. Uncrossed Lines
; int maxUncrossedLines(int* nums1, int nums1Size, int* nums2, int nums2Size)
;
; 连线不交叉 = 最长公共子序列，用滚动数组做 LCS DP。

section .bss
align 4
uc_prev: resd 1024
uc_cur:  resd 1024

section .text
global maxUncrossedLines
maxUncrossedLines:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     rbp, rdx
    mov     r13d, ecx
    lea     r14, [rel uc_prev]
    lea     r15, [rel uc_cur]

    xor     eax, eax
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jg      .cpd
    mov     [r14 + rcx*4], eax
    inc     ecx
    jmp     .cp
.cpd:
    mov     r8d, 1
.i:
    cmp     r8d, r12d
    jg      .id
    mov     dword [r15], 0
    movsxd  rax, r8d
    mov     r9d, [rbx + rax*4 - 4]
    mov     r10d, 1
.j:
    cmp     r10d, r13d
    jg      .jd
    movsxd  rcx, r10d
    mov     edx, [rbp + rcx*4 - 4]
    cmp     r9d, edx
    jne     .ne
    mov     eax, [r14 + rcx*4 - 4]
    inc     eax
    jmp     .st
.ne:
    mov     eax, [r14 + rcx*4]
    mov     edx, [r15 + rcx*4 - 4]
    cmp     edx, eax
    jle     .st
    mov     eax, edx
.st:
    mov     [r15 + rcx*4], eax
    inc     r10d
    jmp     .j
.jd:
    xchg    r14, r15
    inc     r8d
    jmp     .i
.id:
    movsxd  rcx, r13d
    mov     eax, [r14 + rcx*4]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits