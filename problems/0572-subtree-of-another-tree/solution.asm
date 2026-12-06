; LeetCode 572. Subtree of Another Tree
; bool isSubtree(struct TreeNode *root, struct TreeNode *subRoot)
; 对每个结点调用一次结构等价判断，命中即返回，否则递归左右子树。
;
; System V AMD64 ABI

default rel

section .text
global isSubtree
isSubtree:
    test    rdi, rdi
    jz      .no
    push    rbx
    push    r12
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12, rsi
    mov     rdi, rbx
    call    tree_same
    test    eax, eax
    jnz     .yes
    mov     rdi, qword [rbx + 8]
    mov     rsi, r12
    call    isSubtree
    test    eax, eax
    jnz     .yes
    mov     rdi, qword [rbx + 16]
    mov     rsi, r12
    call    isSubtree
    jmp     .out
.yes:
    mov     eax, 1
.out:
    add     rsp, 8
    pop     r12
    pop     rbx
    ret
.no:
    xor     eax, eax
    ret

tree_same:
    cmp     rdi, rsi
    je      .same
    test    rdi, rdi
    jz      .diff
    test    rsi, rsi
    jz      .diff
    mov     eax, dword [rdi]
    cmp     eax, dword [rsi]
    jne     .diff
    push    rbx
    push    r12
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12, rsi
    mov     rdi, qword [rbx + 8]
    mov     rsi, qword [r12 + 8]
    call    tree_same
    test    eax, eax
    jz      .done
    mov     rdi, qword [rbx + 16]
    mov     rsi, qword [r12 + 16]
    call    tree_same
.done:
    add     rsp, 8
    pop     r12
    pop     rbx
    ret
.same:
    mov     eax, 1
    ret
.diff:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
