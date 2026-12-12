; LeetCode 115. Distinct Subsequences
; int numDistinct(char *s, char *t)

default rel

%define MAXL 1024

section .bss
align 4
d15_dp: resd MAXL

section .text

global numDistinct
numDistinct:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13, rsi

    xor     r14d, r14d
.lt:
    movsxd  rax, r14d
    cmp     byte [r13 + rax], 0
    je      .ltd
    inc     r14d
    jmp     .lt
.ltd:
    lea     rdi, [rel d15_dp]
    xor     ecx, ecx
.z:
    cmp     ecx, r14d
    jg      .zd
    mov     dword [rdi + rcx*4], 0
    inc     ecx
    jmp     .z
.zd:
    mov     dword [rel d15_dp], 1

    xor     ebx, ebx
.sloop:
    movsxd  rax, ebx
    movzx   r15d, byte [r12 + rax]
    test    r15d, r15d
    jz      .done
    mov     ecx, r14d
.jloop:
    test    ecx, ecx
    jle     .snext
    movsxd  rdx, ecx
    movzx   eax, byte [r13 + rdx - 1]
    cmp     eax, r15d
    jne     .jnext
    lea     rdi, [rel d15_dp]
    mov     eax, [rdi + rdx*4 - 4]
    add     [rdi + rdx*4], eax
.jnext:
    dec     ecx
    jmp     .jloop
.snext:
    inc     ebx
    jmp     .sloop
.done:
    lea     rax, [rel d15_dp]
    movsxd  rcx, r14d
    mov     eax, [rax + rcx*4]

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
