; LeetCode 589. N-ary Tree Preorder Traversal
; int *preorderNary(struct NaryNode *root, int *returnSize)
; 递归先序：访问结点后遍历 children 数组；结果写入静态缓冲区。
;
; NaryNode: val 0, numChildren 4, children 8

default rel

section .text
global preorderNary
preorderNary:
    push    rbx
    mov     rbx, rsi                ; returnSize
    mov     dword [rel n589], 0
    call    walk589
    mov     eax, dword [rel n589]
    mov     [rbx], eax
    lea     rax, [rel buf589]
    pop     rbx
    ret

walk589:
    test    rdi, rdi
    jz      .ret
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     eax, [rdi]
    mov     ecx, [rel n589]
    lea     rdx, [rel buf589]
    mov     [rdx+rcx*4], eax
    inc     ecx
    mov     [rel n589], ecx
    mov     r12d, [rdi+4]           ; numChildren
    mov     rbx, [rdi+8]            ; children
    xor     r13d, r13d
.loop:
    cmp     r13d, r12d
    jge     .done
    mov     rdi, [rbx+r13*8]
    call    walk589
    inc     r13d
    jmp     .loop
.done:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
.ret:
    ret

section .bss
align 8
buf589: resd 10000
n589:   resd 1

section .note.GNU-stack noalloc noexec nowrite progbits