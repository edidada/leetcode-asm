; LeetCode 1302. Deepest Leaves Sum
; int deepestLeavesSum(struct TreeNode* root)
;
; 两趟 DFS：先求最大深度，再累加处于最大深度节点的值。

section .text
global deepestLeavesSum
deepestLeavesSum:
    push    rbx
    push    r12
    mov     rbx, rdi
    xor     esi, esi
    call    depth02
    mov     r12d, eax
    dec     r12d                      ; depth02 返回「深度+1」
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r12d
    call    sum02
    pop     r12
    pop     rbx
    ret

; int depth02(node, d)
depth02:
    test    rdi, rdi
    jz      .z
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi
    mov     rdi, [rbx+8]
    lea     esi, [r12d+1]
    call    depth02
    mov     r13d, eax
    mov     rdi, [rbx+16]
    lea     esi, [r12d+1]
    call    depth02
    cmp     eax, r13d
    jge     .r
    mov     eax, r13d
.r:
    pop     r13
    pop     r12
    pop     rbx
    ret
.z:
    mov     eax, esi
    ret

; int sum02(node, d, target)
sum02:
    test    rdi, rdi
    jz      .z
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    xor     r14d, r14d
    cmp     r12d, r13d
    jne     .ch
    mov     eax, [rbx]
    mov     r14d, eax
.ch:
    mov     rdi, [rbx+8]
    lea     esi, [r12d+1]
    mov     edx, r13d
    call    sum02
    add     r14d, eax
    mov     rdi, [rbx+16]
    lea     esi, [r12d+1]
    mov     edx, r13d
    call    sum02
    add     r14d, eax
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.z:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits