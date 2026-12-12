; LeetCode 1041. Robot Bounded In Circle
; bool isRobotBounded(char* instructions)
;
; 走完一遍后：若回到原点，或朝向不再是初始的正北，则轨迹被限制在圈里；
; 仍朝北且不在原点则每轮都朝同方向平移，不收敛。

section .text
global isRobotBounded
isRobotBounded:
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    xor     r8d, r8d
.pass:
    mov     rcx, rbx
    xor     r12d, r12d
    xor     r13d, r13d
.ch:
    movzx   eax, byte [rcx]
    test    al, al
    jz      .pdone
    inc     rcx
    cmp     al, 'G'
    je      .g
    cmp     al, 'L'
    je      .l
    inc     r8d
    and     r8d, 3
    jmp     .ch
.l:
    dec     r8d
    and     r8d, 3
    jmp     .ch
.g:
    test    r8d, r8d
    jz      .gn
    cmp     r8d, 1
    je      .ge
    cmp     r8d, 2
    je      .gs
    dec     r12d
    jmp     .ch
.gn:
    inc     r13d
    jmp     .ch
.ge:
    inc     r12d
    jmp     .ch
.gs:
    dec     r13d
    jmp     .ch
.pdone:
    test    r12d, r12d
    jne     .notorigin
    test    r13d, r13d
    jne     .notorigin
    mov     eax, 1
    jmp     .out
.notorigin:
    test    r8d, r8d
    jz      .no
    mov     eax, 1
    jmp     .out
.no:
    xor     eax, eax
.out:
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits