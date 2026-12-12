; LeetCode 1161. Maximum Level Sum of a Binary Tree
; int maxLevelSum(struct TreeNode* root)
;
; 层序遍历：每层累加节点值，记录和最大的一层（并列取层号最小）。

section .bss
align 8
mls_q: resq 10005

section .text
global maxLevelSum
maxLevelSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    lea     rbx, [rel mls_q]
    mov     [rbx], rdi
    mov     r12d, 1
    xor     r13d, r13d
    mov     r14, -9223372036854775808
    xor     r15d, r15d
    mov     ebp, 1
.level:
    cmp     r13d, r12d
    jge     .done
    xor     ecx, ecx
    mov     r8d, r12d
.sum:
    cmp     r13d, r8d
    jge     .sumd
    movsxd  rax, r13d
    mov     rax, [rbx + rax*8]
    movsxd  rdx, dword [rax]
    add     rcx, rdx
    mov     r9, [rax + 8]
    test    r9, r9
    jz      .n1
    movsxd  rdx, r12d
    mov     [rbx + rdx*8], r9
    inc     r12d
.n1:
    mov     r9, [rax + 16]
    test    r9, r9
    jz      .n2
    movsxd  rdx, r12d
    mov     [rbx + rdx*8], r9
    inc     r12d
.n2:
    inc     r13d
    jmp     .sum
.sumd:
    cmp     rcx, r14
    jle     .next
    mov     r14, rcx
    mov     r15d, ebp
.next:
    inc     ebp
    jmp     .level
.done:
    mov     eax, r15d
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits