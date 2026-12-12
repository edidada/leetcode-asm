; LeetCode 105. Construct Binary Tree from Preorder and Inorder Traversal
; struct TreeNode *buildTree(int *preorder, int preorderSize, int *inorder, int inorderSize)

default rel

extern malloc

section .text

; b5_rec(pre, in, ps, pe, is)
b5_rec:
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
    cmp     r14d, r15d
    jge     .null

    movsxd  rcx, r14d
    mov     eax, [r12 + rcx*4]
    mov     ebp, ebx
    mov     r9d, r15d
    sub     r9d, r14d
    add     r9d, ebx
.find:
    cmp     ebp, r9d
    jge     .null
    movsxd  rcx, ebp
    cmp     [r13 + rcx*4], eax
    je      .found
    inc     ebp
    jmp     .find
.found:
    mov     rdi, r12
    mov     rsi, r13
    mov     edx, r14d
    inc     edx
    mov     ecx, r14d
    inc     ecx
    add     ecx, ebp
    sub     ecx, ebx
    mov     r8d, ebx
    call    b5_rec
    mov     [rsp], rax

    mov     rdi, r12
    mov     rsi, r13
    mov     edx, r14d
    inc     edx
    add     edx, ebp
    sub     edx, ebx
    mov     ecx, r15d
    lea     r8d, [rbp + 1]
    call    b5_rec
    mov     [rsp + 8], rax

    mov     edi, 24
    call    malloc wrt ..plt
    movsxd  rcx, r14d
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

global buildTree
buildTree:
    mov     r8d, 0
    mov     r10d, esi
    mov     rsi, rdx
    xor     edx, edx
    mov     ecx, r10d
    jmp     b5_rec

section .note.GNU-stack noalloc noexec nowrite progbits
