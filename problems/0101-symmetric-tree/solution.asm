; LeetCode 101. Symmetric Tree
; bool isSymmetric(struct TreeNode *root)
; 把树拆成左右两棵子树，用镜像规则递归比较：左的左对应右的右，左的右对应右的左。
;
; System V AMD64 ABI

default rel

section .text
global isSymmetric
isSymmetric:
    test    rdi, rdi
    jz      .trivial
    mov     rax, rdi
    mov     rdi, qword [rax + 8]
    mov     rsi, qword [rax + 16]
    jmp     mirror

.trivial:
    mov     eax, 1
    ret

mirror:
    cmp     rdi, rsi
    je      .m_same
    test    rdi, rdi
    jz      .m_diff
    test    rsi, rsi
    jz      .m_diff
    mov     eax, dword [rdi]
    cmp     eax, dword [rsi]
    jne     .m_diff
    push    rbx
    push    r12
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12, rsi
    mov     rdi, qword [rbx + 8]
    mov     rsi, qword [r12 + 16]
    call    mirror
    test    eax, eax
    jz      .m_done
    mov     rdi, qword [rbx + 16]
    mov     rsi, qword [r12 + 8]
    call    mirror
.m_done:
    add     rsp, 8
    pop     r12
    pop     rbx
    ret
.m_same:
    mov     eax, 1
    ret
.m_diff:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
