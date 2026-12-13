; LeetCode 590. N-ary Tree Postorder Traversal
; int *postorderNary(struct NaryNode *root, int *returnSize)
; 递归后序：先遍历全部 children，再写入当前结点值。
;
; NaryNode: val 0, numChildren 4, children 8

default rel

section .text
global postorderNary
postorderNary:
    push    rbx
    mov     rbx, rsi
    mov     dword [rel n590], 0
    call    walk590
    mov     eax, dword [rel n590]
    mov     [rbx], eax
    lea     rax, [rel buf590]
    pop     rbx
    ret

walk590:
    test    rdi, rdi
    jz      .ret
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12d, [rdi+4]
    mov     rbx, [rdi+8]
    mov     r14d, [rdi]             ; val
    xor     r13d, r13d
.loop:
    cmp     r13d, r12d
    jge     .emit
    mov     rdi, [rbx+r13*8]
    call    walk590
    inc     r13d
    jmp     .loop
.emit:
    mov     ecx, [rel n590]
    lea     rdx, [rel buf590]
    mov     [rdx+rcx*4], r14d
    inc     ecx
    mov     [rel n590], ecx
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
.ret:
    ret

section .bss
align 8
buf590: resd 10000
n590:   resd 1

section .note.GNU-stack noalloc noexec nowrite progbits