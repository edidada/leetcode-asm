; LeetCode 557. Reverse Words in a String III
; char *reverseWords557(char *s)
;
; 原地：先整体反转，再逐词反转。

default rel

section .text

rev557:
    cmp     esi, edx
    jge     .ret
.loop:
    movsxd  rax, esi
    movsxd  rcx, edx
    mov     r8b, [rdi + rax]
    mov     r9b, [rdi + rcx]
    mov     [rdi + rax], r9b
    mov     [rdi + rcx], r8b
    inc     esi
    dec     edx
    cmp     esi, edx
    jl      .loop
.ret:
    ret

global reverseWords557
reverseWords557:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    xor     r13d, r13d
.slen:
    cmp     byte [r12 + r13], 0
    je      .slend
    inc     r13d
    jmp     .slen
.slend:
    mov     rdi, r12
    xor     esi, esi
    mov     edx, r13d
    dec     edx
    call    rev557

    xor     ebp, ebp
.outer:
    cmp     ebp, r13d
    jge     .done
.skip:
    cmp     ebp, r13d
    jge     .done
    movsxd  rax, ebp
    cmp     byte [r12 + rax], ' '
    jne     .word
    inc     ebp
    jmp     .skip
.word:
    mov     r14d, ebp
.wloop:
    cmp     ebp, r13d
    jge     .wend
    movsxd  rax, ebp
    cmp     byte [r12 + rax], ' '
    je      .wend
    inc     ebp
    jmp     .wloop
.wend:
    mov     rdi, r12
    mov     esi, r14d
    mov     edx, ebp
    dec     edx
    call    rev557
    jmp     .outer
.done:
    mov     rax, r12
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret