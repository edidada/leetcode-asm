; LeetCode 1191. K-Concatenation Maximum Sum
; int kConcatenationMaxSum(int* arr, int n, int k)
;
; 记 sum 为数组总和，best1 为单份数组的最大子段和，best2 为两份拼起来的最大子段和。
; k == 1 时答案就是 best1；k >= 2 时若 sum > 0，可以吃满中间 (k-2) 份，
; 答案 = best2 + (k-2)·sum，否则答案就是 best2。全程对 1e9+7 取模。

section .text
global kConcatenationMaxSum
kConcatenationMaxSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx

    xor     r14, r14
    xor     ebp, ebp
.sub:
    cmp     ebp, r12d
    jge     .subd
    movsxd  rax, ebp
    movsxd  rcx, dword [rbx + rax*4]
    add     r14, rcx
    inc     ebp
    jmp     .sub
.subd:
    ; best1：单份 Kadane（允许空段）
    xor     r15, r15
    xor     r8, r8
    xor     ebp, ebp
.k1:
    cmp     ebp, r12d
    jge     .k1d
    movsxd  rax, ebp
    movsxd  rcx, dword [rbx + rax*4]
    add     r8, rcx
    test    r8, r8
    jns     .k1n
    xor     r8, r8
.k1n:
    cmp     r8, r15
    jle     .k1s
    mov     r15, r8
.k1s:
    inc     ebp
    jmp     .k1
.k1d:
    cmp     r13d, 1
    jg      .twice
    mov     rax, r15
    jmp     .mod
.twice:
    ; best2：两份拼接的最长不超过 2n 的最大子段和
    xor     r9, r9
    xor     r8, r8
    mov     ecx, r12d
    add     ecx, r12d
    xor     ebp, ebp
.k2:
    cmp     ebp, ecx
    jge     .k2d
    mov     eax, ebp
    cmp     eax, r12d
    jl      .k2i
    sub     eax, r12d
.k2i:
    cdqe
    movsxd  rdx, dword [rbx + rax*4]
    add     r8, rdx
    test    r8, r8
    jns     .k2n
    xor     r8, r8
.k2n:
    cmp     r8, r9
    jle     .k2s
    mov     r9, r8
.k2s:
    inc     ebp
    jmp     .k2
.k2d:
    mov     rax, r9
    test    r14, r14
    jle     .mod
    mov     rcx, r13
    sub     rcx, 2
    imul    rcx, r14
    add     rax, rcx
.mod:
    mov     rcx, 1000000007
    xor     edx, edx
    div     rcx
    mov     rax, rdx
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits