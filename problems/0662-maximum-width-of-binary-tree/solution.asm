; LeetCode 662. Maximum Width of Binary Tree
; int widthOfBinaryTree(struct TreeNode *root)
; 层序 BFS，每个节点带完全二叉树下标（左 2i、右 2i+1），
; 每层把下标减去该层首元素避免溢出，宽度 = 末下标 - 首下标 + 1。
;
; TreeNode: val@0, left@8, right@16
; System V AMD64 ABI: rdi = root, 返回值 eax

default rel

section .text
global widthOfBinaryTree
widthOfBinaryTree:
    test    rdi, rdi
    jz      .zero
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    lea     r10, [rel qn662]
    lea     r11, [rel qi662]
    mov     [r10], rdi
    mov     qword [r11], 0
    xor     r12d, r12d
    mov     r13d, 1
    xor     r14d, r14d
.lvl:
    cmp     r12d, r13d
    jge     .done
    movsxd  rax, r12d
    mov     rbp, [r11 + rax*8]
    movsxd  rcx, r13d
    dec     rcx
    mov     r9, [r11 + rcx*8]
    sub     r9, rbp
    inc     r9
    cmp     r9, r14
    jle     .nw
    mov     r14, r9
.nw:
    mov     r15d, r13d
    mov     ebx, r12d
.lev:
    cmp     ebx, r13d
    jge     .levd
    movsxd  rax, ebx
    mov     rdi, [r10 + rax*8]
    mov     r8, [r11 + rax*8]
    sub     r8, rbp
    add     r8, r8
    mov     rax, [rdi + 8]
    test    rax, rax
    jz      .nl
    movsxd  rcx, r15d
    mov     [r10 + rcx*8], rax
    mov     [r11 + rcx*8], r8
    inc     r15d
.nl:
    mov     rax, [rdi + 16]
    test    rax, rax
    jz      .nr
    movsxd  rcx, r15d
    mov     [r10 + rcx*8], rax
    lea     r9, [r8 + 1]
    mov     [r11 + rcx*8], r9
    inc     r15d
.nr:
    inc     ebx
    jmp     .lev
.levd:
    mov     r12d, r13d
    mov     r13d, r15d
    jmp     .lvl
.done:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.zero:
    xor     eax, eax
    ret

section .bss
qn662: resq 4096
qi662: resq 4096

section .note.GNU-stack noalloc noexec nowrite progbits
