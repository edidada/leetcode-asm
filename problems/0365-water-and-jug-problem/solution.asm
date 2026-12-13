; LeetCode 365. Water and Jug Problem
; bool canMeasureWater(int x, int y, int target)
;
; 能倒出 target 当且仅当 target 不超过两壶总容量且 target 是 gcd(x,y) 的倍数（x 或 y 为 0 时单独判断）。

default rel

section .text

global canMeasureWater
canMeasureWater:
    push    rbx
    push    r12
    push    r13

    movsxd  r12, edi
    movsxd  r13, esi
    movsxd  rbx, edx

    mov     rax, r12
    add     rax, r13
    cmp     rbx, rax
    jg      .no
    test    rbx, rbx
    jz      .yes
    test    r12, r12
    jnz     .gcd
    test    r13, r13
    jz      .no
    mov     rax, rbx
    xor     edx, edx
    div     r13
    test    rdx, rdx
    jz      .yes
    jmp     .no
.gcd:
    test    r13, r13
    jnz     .gcd_loop
    mov     rax, rbx
    xor     edx, edx
    div     r12
    test    rdx, rdx
    jz      .yes
    jmp     .no
.gcd_loop:
    mov     r8, r12
    mov     r9, r13
.gl:
    mov     rax, r8
    xor     edx, edx
    div     r9
    mov     r8, r9
    mov     r9, rdx
    test    r9, r9
    jnz     .gl
    mov     rax, rbx
    xor     edx, edx
    div     r8
    test    rdx, rdx
    jz      .yes
.no:
    xor     eax, eax
    jmp     .ret
.yes:
    mov     eax, 1
.ret:
    pop     r13
    pop     r12
    pop     rbx
    ret