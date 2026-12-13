; LeetCode 513. Find Bottom Left Tree Value
; int findBottomLeftValue(struct TreeNode *root)
;
; 层序遍历，每层第一个结点的值就是该层最左值，最后一层的最左值即答案。

default rel

section .bss
align 8
q513: resq 10001

section .text

global findBottomLeftValue
findBottomLeftValue:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    lea     r12, [rel q513]
    mov     [r12], rdi
    xor     r13d, r13d               ; head
    mov     r14d, 1                  ; tail
    xor     r15d, r15d               ; answer
.while:
    cmp     r13d, r14d
    jge     .done
    mov     ebx, r14d
    sub     ebx, r13d                ; 当前层结点数
    movsxd  rax, r13d
    mov     rax, [r12 + rax*8]
    mov     r15d, [rax]
.level:
    movsxd  rax, r13d
    mov     rbp, [r12 + rax*8]
    inc     r13d
    mov     rdx, [rbp + 8]
    test    rdx, rdx
    jz      .noright
    movsxd  rax, r14d
    mov     [r12 + rax*8], rdx
    inc     r14d
.noright:
    mov     rdx, [rbp + 16]
    test    rdx, rdx
    jz      .noleft
    movsxd  rax, r14d
    mov     [r12 + rax*8], rdx
    inc     r14d
.noleft:
    dec     ebx
    jnz     .level
    jmp     .while
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret