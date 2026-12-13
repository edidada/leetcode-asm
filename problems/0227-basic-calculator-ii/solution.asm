; LeetCode 227. Basic Calculator II
; int calculateII(char *s)
;
; 单次扫描：term 累积乘除，result 累积加减；最后补上最后一个 term。

default rel

section .text

global calculateII
calculateII:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    xor     r13d, r13d
    xor     r14d, r14d
    mov     ebp, 43
.loop:
.sp:
    cmp     byte [r12], 32
    jne     .spd
    inc     r12
    jmp     .sp
.spd:
    xor     ebx, ebx
.dg:
    movzx   eax, byte [r12]
    cmp     eax, 48
    jb      .dgd
    cmp     eax, 57
    ja      .dgd
    imul    ebx, ebx, 10
    sub     eax, 48
    add     ebx, eax
    inc     r12
    jmp     .dg
.dgd:
    cmp     ebp, 43
    jne     .nplus
    add     r13d, r14d
    mov     r14d, ebx
    jmp     .next
.nplus:
    cmp     ebp, 45
    jne     .nminus
    add     r13d, r14d
    neg     ebx
    mov     r14d, ebx
    jmp     .next
.nminus:
    cmp     ebp, 42
    jne     .nmul
    imul    r14d, ebx
    jmp     .next
.nmul:
    mov     eax, r14d
    cdq
    idiv    ebx
    mov     r14d, eax
.next:
.ns:
    cmp     byte [r12], 32
    jne     .nsd
    inc     r12
    jmp     .ns
.nsd:
    movzx   eax, byte [r12]
    test    eax, eax
    jz      .fin
    mov     ebp, eax
    inc     r12
    jmp     .loop
.fin:
    add     r13d, r14d
    mov     eax, r13d
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits