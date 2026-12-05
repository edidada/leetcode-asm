; LeetCode 559. Maximum Depth of N-ary Tree
; int maxDepthNary(struct NaryNode *root)
; 递归求所有子树的最大深度，返回 1 + max。
;
; NaryNode: val 在偏移 0，numChildren 在偏移 4，children 在偏移 8

default rel

section .text
global maxDepthNary
maxDepthNary:
    test    rdi, rdi
    jz      .zero

    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    xor     r12d, r12d              ; best depth
    xor     r13d, r13d              ; child index

.loop:
    cmp     r13d, dword [rbx + 4]
    jge     .done
    mov     rax, qword [rbx + 8]
    mov     rdi, qword [rax + r13*8]
    call    maxDepthNary
    cmp     eax, r12d
    cmovg   r12d, eax
    inc     r13d
    jmp     .loop

.done:
    lea     eax, [r12 + 1]
    pop     r13
    pop     r12
    pop     rbx
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
