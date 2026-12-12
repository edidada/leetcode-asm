; LeetCode 85. Maximal Rectangle
; int maximalRectangle(char **matrix, int matrixSize, int *matrixColSize)

default rel

%define MAXC 512

section .bss
align 8
mr_h:  resd MAXC
mr_st: resd MAXC + 8

section .text

global maximalRectangle
maximalRectangle:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    test    r13d, r13d
    jle     .zero
    mov     r14d, [rdx]

    lea     rdi, [rel mr_h]
    xor     eax, eax
    mov     ecx, MAXC
    rep stosd

    xor     ebx, ebx
    xor     r15d, r15d
.rowloop:
    cmp     r15d, r13d
    jge     .done
    movsxd  rax, r15d
    mov     rsi, [r12 + rax*8]
    xor     r8d, r8d
.col:
    cmp     r8d, r14d
    jge     .hist
    movsxd  rax, r8d
    movzx   edx, byte [rsi + rax]
    lea     rdi, [rel mr_h]
    cmp     edx, 49
    jne     .cz
    inc     dword [rdi + rax*4]
    jmp     .cn
.cz:
    mov     dword [rdi + rax*4], 0
.cn:
    inc     r8d
    jmp     .col
.hist:
    xor     r9d, r9d
    xor     r8d, r8d
.hl:
    cmp     r8d, r14d
    jg      .rn
    xor     r11d, r11d
    cmp     r8d, r14d
    jge     .hp
    lea     rdi, [rel mr_h]
    movsxd  rax, r8d
    mov     r11d, [rdi + rax*4]
.hp:
    test    r9d, r9d
    jz      .push
    lea     rdi, [rel mr_st]
    mov     eax, r9d
    dec     eax
    movsxd  rax, eax
    mov     edx, [rdi + rax*4]
    lea     rsi, [rel mr_h]
    movsxd  rcx, edx
    mov     ecx, [rsi + rcx*4]
    cmp     ecx, r11d
    jle     .push
    dec     r9d
    mov     ecx, r8d
    test    r9d, r9d
    jz      .wok
    lea     rdi, [rel mr_st]
    mov     eax, r9d
    dec     eax
    movsxd  rax, eax
    mov     eax, [rdi + rax*4]
    sub     ecx, eax
    dec     ecx
.wok:
    lea     rsi, [rel mr_h]
    movsxd  rax, edx
    mov     eax, [rsi + rax*4]
    imul    eax, ecx
    cmp     eax, ebx
    jle     .hp
    mov     ebx, eax
    jmp     .hp
.push:
    lea     rdi, [rel mr_st]
    movsxd  rax, r9d
    mov     [rdi + rax*4], r8d
    inc     r9d
    inc     r8d
    jmp     .hl
.rn:
    inc     r15d
    jmp     .rowloop
.done:
    mov     eax, ebx
    jmp     .out
.zero:
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
