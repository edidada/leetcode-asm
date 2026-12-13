; LeetCode 951. Flip Equivalent Binary Trees
; bool flipEquiv(struct TreeNode *root1, struct TreeNode *root2)
;
; 递归：根值必须相同；子树要么「同序」等价，要么「交换后」等价。

default rel

section .text

global flipEquiv
flipEquiv:
    test    rdi, rdi
    jnz     .n1
    test    rsi, rsi
    jz      .true
    jmp     .false
.n1:
    test    rsi, rsi
    jz      .false
    mov     eax, [rdi]
    cmp     eax, [rsi]
    jne     .false
    push    rdi
    push    rsi
    mov     rdi, [rdi + 8]
    mov     rsi, [rsi + 8]
    call    flipEquiv
    pop     rsi
    pop     rdi
    test    eax, eax
    jz      .cross
    push    rdi
    push    rsi
    mov     rdi, [rdi + 16]
    mov     rsi, [rsi + 16]
    call    flipEquiv
    pop     rsi
    pop     rdi
    test    eax, eax
    jz      .cross
    jmp     .true
.cross:
    push    rdi
    push    rsi
    mov     rdi, [rdi + 8]
    mov     rsi, [rsi + 16]
    call    flipEquiv
    pop     rsi
    pop     rdi
    test    eax, eax
    jz      .false
    push    rdi
    push    rsi
    mov     rdi, [rdi + 16]
    mov     rsi, [rsi + 8]
    call    flipEquiv
    pop     rsi
    pop     rdi
    test    eax, eax
    jz      .false
.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret
