; LeetCode 1425. Constrained Subsequence Sum
; int constrainedSubsetSum(int* nums, int numsSize, int k)
;
; best[i] = nums[i] + max(0, max(best[j], i-k <= j < i))，用单调队列维护窗口最大值。

section .bss
best25: resd 100005
dq25:   resd 100005

section .text
global constrainedSubsetSum
constrainedSubsetSum:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    lea     r14, [rel dq25]
    lea     r10, [rel best25]
    xor     r8d, r8d                 ; head
    xor     r9d, r9d                 ; tail
    mov     r15d, 0x80000000         ; 答案（取最大 best）
    xor     ecx, ecx                 ; i
.l:
    cmp     ecx, r12d
    jge     .dn
    mov     edx, ecx
    sub     edx, r13d                ; i - k
.fr:
    cmp     r8d, r9d
    jge     .frd
    movsxd  rax, r8d
    mov     esi, [r14 + rax*4]
    cmp     esi, edx
    jge     .frd
    inc     r8d
    jmp     .fr
.frd:
    xor     esi, esi                 ; prev = max(0, best[dq.head])
    cmp     r8d, r9d
    jge     .pvd
    movsxd  rax, r8d
    mov     eax, [r14 + rax*4]
    movsxd  rax, eax
    mov     esi, [r10 + rax*4]
    test    esi, esi
    jns     .pvd
    xor     esi, esi
.pvd:
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    add     eax, esi                 ; cur
    movsxd  rdx, ecx
    mov     [r10 + rdx*4], eax
    mov     esi, eax
.pb:
    cmp     r8d, r9d
    jge     .pbd
    mov     edx, r9d
    dec     edx
    movsxd  rax, edx
    mov     eax, [r14 + rax*4]
    movsxd  rax, eax
    mov     edi, [r10 + rax*4]
    cmp     edi, esi
    jg      .pbd
    dec     r9d
    jmp     .pb
.pbd:
    movsxd  rax, r9d
    mov     [r14 + rax*4], ecx
    inc     r9d
    cmp     esi, r15d
    jle     .nx
    mov     r15d, esi
.nx:
    inc     ecx
    jmp     .l
.dn:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
