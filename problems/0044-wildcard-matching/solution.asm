; LeetCode 44. Wildcard Matching
; bool isMatch(char *s, char *p)

default rel

%define MAXL 2048

section .bss
align 8
wm_a: resb MAXL
wm_b: resb MAXL

section .text

global isMatch
isMatch:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13, rsi

    xor     r14d, r14d
.ls:
    movsxd  rax, r14d
    cmp     byte [r12 + rax], 0
    je      .ls_done
    inc     r14d
    jmp     .ls
.ls_done:
    xor     r15d, r15d
.lp:
    movsxd  rax, r15d
    cmp     byte [r13 + rax], 0
    je      .lp_done
    inc     r15d
    jmp     .lp
.lp_done:
    lea     r8, [rel wm_a]
    lea     r9, [rel wm_b]

    mov     byte [r8], 1
    mov     ecx, 1
.init:
    cmp     ecx, r15d
    jg      .init_done
    movsxd  rax, ecx
    movzx   edx, byte [r13 + rax - 1]
    cmp     edx, 42
    jne     .init_zero
    cmp     byte [r8 + rax - 1], 0
    je      .init_zero
    mov     byte [r8 + rax], 1
    inc     ecx
    jmp     .init
.init_zero:
    movsxd  rax, ecx
    mov     byte [r8 + rax], 0
    inc     ecx
    jmp     .init
.init_done:
    xor     r10d, r10d
.i_loop:
    cmp     r10d, r14d
    jge     .res
    mov     byte [r9], 0
    mov     ecx, 1
.j_loop:
    cmp     ecx, r15d
    jg      .row_done
    movsxd  rax, ecx
    movzx   edx, byte [r13 + rax - 1]
    cmp     edx, 42
    je      .star
    cmp     edx, 63
    je      .single
    movsxd  rax, r10d
    movzx   ebx, byte [r12 + rax - 1]
    cmp     edx, ebx
    jne     .set_zero
.single:
    movsxd  rax, ecx
    movzx   ebx, byte [r8 + rax - 1]
    mov     [r9 + rax], bl
    inc     ecx
    jmp     .j_loop
.star:
    movsxd  rax, ecx
    movzx   ebx, byte [r9 + rax - 1]
    movzx   edx, byte [r8 + rax]
    or      ebx, edx
    test    ebx, ebx
    jz      .set_zero
    mov     byte [r9 + rax], 1
    inc     ecx
    jmp     .j_loop
.set_zero:
    movsxd  rax, ecx
    mov     byte [r9 + rax], 0
    inc     ecx
    jmp     .j_loop
.row_done:
    mov     rax, r8
    mov     r8, r9
    mov     r9, rax
    inc     r10d
    jmp     .i_loop

.res:
    movsxd  rax, r15d
    movzx   eax, byte [r8 + rax]

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
