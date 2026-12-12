; LeetCode 124. Binary Tree Maximum Path Sum
; int maxPathSum(struct TreeNode *root)

default rel

section .bss
align 8
mp124_best: resq 1

section .text

; g124(node) -> eax = 以 node 为起点向下的最大链增益（负值截断为 0）
g124:
    test    rdi, rdi
    jz      .z
    push    rbx
    push    rbp
    push    r12

    mov     rbx, rdi
    mov     rdi, [rbx + 8]
    call    g124
    mov     r12d, eax
    mov     rdi, [rbx + 16]
    call    g124
    mov     ebp, eax

    xor     eax, eax
    test    r12d, r12d
    jle     .l0
    mov     eax, r12d
.l0:
    xor     ecx, ecx
    test    ebp, ebp
    jle     .r0
    mov     ecx, ebp
.r0:
    mov     edx, [rbx]
    add     edx, eax
    add     edx, ecx
    movsxd  rdx, edx
    cmp     rdx, [mp124_best]
    jle     .nb
    mov     [mp124_best], rdx
.nb:
    cmp     eax, ecx
    jge     .m1
    mov     eax, ecx
.m1:
    add     eax, [rbx]
    test    eax, eax
    jns     .pos
    xor     eax, eax
.pos:
    pop     r12
    pop     rbp
    pop     rbx
    ret
.z:
    xor     eax, eax
    ret

global maxPathSum
maxPathSum:
    push    rbx
    sub     rsp, 16
    mov     qword [mp124_best], -2147483648
    call    g124
    mov     eax, [mp124_best]
    add     rsp, 16
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits