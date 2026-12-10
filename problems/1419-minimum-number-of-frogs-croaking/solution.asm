; LeetCode 1419. Minimum Number of Frogs Croaking
; int minNumberOfFrogs(char* croakOfFrogs)
;
; 用一个 5 级流水线统计同时进行中的叫声数量，任一字符不按顺序出现即非法。

section .text
global minNumberOfFrogs
minNumberOfFrogs:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    xor     r12d, r12d                ; c
    xor     r13d, r13d                ; r
    xor     r14d, r14d                ; o
    xor     r15d, r15d                ; a
    xor     r8d, r8d                  ; k（已完成的不可再配对，直接丢弃）
    xor     r9d, r9d                  ; 同时进行中的最大数量
    xor     r10d, r10d                ; 进行中的总量
    xor     ecx, ecx
.l:
    movsxd  rax, ecx
    movzx   eax, byte [rbx + rax]
    test    eax, eax
    jz      .fin
    cmp     eax, 'c'
    je      .cc
    cmp     eax, 'r'
    je      .cr
    cmp     eax, 'o'
    je      .co
    cmp     eax, 'a'
    je      .ca
    cmp     eax, 'k'
    je      .ck
    jmp     .bad
.cc:
    inc     r12d
    inc     r10d
    cmp     r10d, r9d
    jle     .nx
    mov     r9d, r10d
    jmp     .nx
.cr:
    test    r12d, r12d
    jz      .bad
    dec     r12d
    inc     r13d
    jmp     .nx
.co:
    test    r13d, r13d
    jz      .bad
    dec     r13d
    inc     r14d
    jmp     .nx
.ca:
    test    r14d, r14d
    jz      .bad
    dec     r14d
    inc     r15d
    jmp     .nx
.ck:
    test    r15d, r15d
    jz      .bad
    dec     r15d
    dec     r10d
.nx:
    inc     ecx
    jmp     .l
.fin:
    mov     eax, r12d
    or      eax, r13d
    or      eax, r14d
    or      eax, r15d
    jnz     .bad
    mov     eax, r9d
    jmp     .ret
.bad:
    mov     eax, -1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
