; LeetCode 563. Binary Tree Tilt
; int findTilt(struct TreeNode *root)
;
; 后序求子树和，同时累加每个结点 |左和 - 右和|。

default rel

section .bss
align 4
tilt563: resd 1

section .text

post563:
    test    rdi, rdi
    jz      .zero
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     rdi, [rbx + 8]
    call    post563
    mov     r12d, eax
    mov     rdi, [rbx + 16]
    call    post563
    mov     r13d, eax
    mov     eax, r12d
    sub     eax, r13d
    jns     .abs
    neg     eax
.abs:
    add     [rel tilt563], eax
    mov     eax, r12d
    add     eax, r13d
    add     eax, [rbx]
    pop     r13
    pop     r12
    pop     rbx
    ret
.zero:
    xor     eax, eax
    ret

global findTilt
findTilt:
    mov     dword [rel tilt563], 0
    call    post563
    mov     eax, [rel tilt563]
    ret