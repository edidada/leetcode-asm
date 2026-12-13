; LeetCode 199. Binary Tree Right Side View
; int *rightSideView(struct TreeNode *root, int *returnSize)
;
; 层序 BFS（静态队列），每层最后一个节点即右视图元素。

default rel

section .bss
align 8
q199:   resq 256
out199: resd 256

section .text

global rightSideView
rightSideView:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r14, rsi
    test    rdi, rdi
    jz      .empty
    lea     r12, [q199]
    mov     [r12], rdi
    mov     ebx, 1
    xor     ebp, ebp
    xor     r13d, r13d
.lvl:
    cmp     ebp, ebx
    jge     .done
    mov     r8d, ebx
    sub     r8d, ebp
    xor     r9d, r9d
.node:
    mov     rax, [r12 + rbp*8]
    inc     ebp
    mov     rdx, [rax + 8]
    test    rdx, rdx
    jz      .nl
    mov     [r12 + rbx*8], rdx
    inc     ebx
.nl:
    mov     rdx, [rax + 16]
    test    rdx, rdx
    jz      .nr
    mov     [r12 + rbx*8], rdx
    inc     ebx
.nr:
    inc     r9d
    cmp     r9d, r8d
    jl      .node
    mov     ecx, [rax]
    lea     rdx, [out199]
    mov     [rdx + r13*4], ecx
    inc     r13d
    jmp     .lvl
.done:
    mov     [r14], r13d
    lea     rax, [out199]
    jmp     .ret
.empty:
    mov     dword [r14], 0
    lea     rax, [out199]
.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits