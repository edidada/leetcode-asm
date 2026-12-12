; LeetCode 106. Construct Binary Tree from Inorder and Postorder Traversal
; struct TreeNode *buildTreeInPost(int *inorder, int inorderSize, int *postorder, int postorderSize)

default rel

extern malloc

section .text

; b6_rec(in, post, is, ie, ps, pe)
b6_rec:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     r12, rdi
    mov     r13, rsi
    mov     r14d, edx
    mov     r15d, ecx
    mov     ebx, r8d
    mov     ebp, r9d
    cmp     r14d, r15d
    jg      .null

    movsxd  rcx, ebp
    mov     eax, [r13 + rcx*4 - 4]
    mov     r8d, r14d
.find:
    cmp     r8d, r15d
    jg      .null
    movsxd  rcx, r8d
    cmp     [r12 + rcx*4], eax
    je      .found
    inc     r8d
    jmp     .find
.found:
    mov     r10d, r8d
    mov     [rsp + 16], r10

    mov     rdi, r12
    mov     rsi, r13
    mov     edx, r14d
    mov     ecx, r10d
    dec     ecx
    mov     r8d, ebx
    mov     r9d, ebx
    add     r9d, r10d
    sub     r9d, r14d
    dec     r9d
    call    b6_rec
    mov     [rsp], rax

    mov     r10d, [rsp + 16]
    mov     rdi, r12
    mov     rsi, r13
    mov     edx, r10d
    inc     edx
    mov     ecx, r15d
    mov     r8d, ebx
    add     r8d, r10d
    sub     r8d, r14d
    mov     r9d, ebp
    dec     r9d
    call    b6_rec
    mov     [rsp + 8], rax

    mov     edi, 24
    call    malloc wrt ..plt
    mov     r10d, [rsp + 16]
    movsxd  rcx, r10d
    mov     edx, [r12 + rcx*4]
    mov     [rax], edx
    mov     rdx, [rsp]
    mov     [rax + 8], rdx
    mov     rdx, [rsp + 8]
    mov     [rax + 16], rdx
    jmp     .done
.null:
    xor     eax, eax
.done:
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global buildTreeInPost
buildTreeInPost:
    mov     r8d, 0
    mov     r9d, ecx
    dec     r9d
    mov     ecx, esi
    dec     ecx
    mov     rsi, rdx
    xor     edx, edx
    jmp     b6_rec

section .note.GNU-stack noalloc noexec nowrite progbits
