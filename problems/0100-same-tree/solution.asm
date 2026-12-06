; LeetCode 100. Same Tree
; bool isSameTree(struct TreeNode *p, struct TreeNode *q)
; 先比较当前结点值，再递归比较左右子树；任一为空而另一个非空即不同。
;
; System V AMD64 ABI

default rel

section .text
global isSameTree
isSameTree:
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
    call    isSameTree
    test    eax, eax
    jz      .done
    mov     rdi, qword [rbx + 16]
    mov     rsi, qword [r12 + 16]
    call    isSameTree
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
