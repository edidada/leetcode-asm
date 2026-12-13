; 902. Numbers At Most N Given Digit Set
; int atMostNGivenDigitSet(char **digits, int digitsSize, int n)
; 逐位统计：短于 len(n) 的位直接累加 d^k，等长时按前缀是否可用累加并决定是否提前结束。
default rel
section .bss
align 32
dg902: resd 16
pw902: resq 16
section .text
global atMostNGivenDigitSet
atMostNGivenDigitSet:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    lea     rbx, [rel dg902]
    mov     eax, r14d
    xor     ecx, ecx
.dv:
    xor     edx, edx
    mov     r8d, 10
    div     r8d
    mov     [rbx + rcx*4], edx
    inc     ecx
    test    eax, eax
    jnz     .dv
    mov     r15d, ecx
    lea     rbp, [rel pw902]
    mov     qword [rbp], 1
    movsxd  rax, r13d
    mov     ecx, 1
.pw:
    cmp     ecx, r15d
    jg      .pwd
    mov     rdx, [rbp + rcx*8 - 8]
    imul    rdx, rax
    mov     [rbp + rcx*8], rdx
    inc     ecx
    jmp     .pw
.pwd:
    xor     r8d, r8d
    mov     ecx, 1
    mov     edx, r15d
    dec     edx
.sm:
    test    edx, edx
    jle     .smd
    movsxd  rax, ecx
    add     r8, [rbp + rax*8]
    inc     ecx
    dec     edx
    jmp     .sm
.smd:
    xor     r9d, r9d
.po:
    cmp     r9d, r15d
    jge     .plus
    mov     eax, r15d
    dec     eax
    sub     eax, r9d
    movsxd  rax, eax
    mov     r10d, [rbx + rax*4]
    xor     ecx, ecx
    xor     r11d, r11d
.cn:
    cmp     ecx, r13d
    jge     .cnd
    movsxd  rdx, ecx
    mov     rdx, [r12 + rdx*8]
    movzx   esi, byte [rdx]
    cmp     esi, r10d
    jge     .cnx
    inc     r11d
.cnx:
    inc     ecx
    jmp     .cn
.cnd:
    movsxd  rdx, r11d
    mov     ecx, r15d
    dec     ecx
    sub     ecx, r9d
    movsxd  rcx, ecx
    imul    rdx, [rbp + rcx*8]
    add     r8, rdx
    xor     ecx, ecx
.in:
    cmp     ecx, r13d
    jge     .inf
    movsxd  rdx, ecx
    mov     rdx, [r12 + rdx*8]
    movzx   esi, byte [rdx]
    cmp     esi, r10d
    je      .inx
    inc     ecx
    jmp     .in
.inx:
    inc     r9d
    jmp     .po
.inf:
    mov     rax, r8
    jmp     .ret
.plus:
    inc     r8
    mov     rax, r8
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits