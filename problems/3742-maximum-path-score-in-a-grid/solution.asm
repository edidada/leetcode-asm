; LeetCode 3742. Maximum Path Score in a Grid
; int maxPathScore(int** grid, int gridSize, int* gridColSize, int k)
;
default rel

section .bss
align 4
bufA:   resd 200600
bufB:   resd 200600

section .text
global maxPathScore
maxPathScore:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 96
    mov     [rsp], rdi
    mov     [rsp + 8], rdx
    mov     r12d, esi
    mov     eax, [rdx]
    mov     r13d, eax
    mov     r14d, ecx
    inc     r14d
    mov     eax, r13d
    imul    eax, r14d
    mov     r15d, eax
    lea     rdi, [rel bufA]
    mov     ecx, r15d
    mov     eax, -1
    rep stosd
    lea     rdi, [rel bufB]
    mov     ecx, r15d
    mov     eax, -1
    rep stosd
    lea     rax, [rel bufB]
    mov     [rsp + 56], rax
    lea     rax, [rel bufA]
    mov     [rsp + 64], rax
    xor     ebx, ebx
.row:
    cmp     ebx, r12d
    jge     .rowd
    mov     r8, [rsp + 56]
    mov     r9, [rsp + 64]
    movsxd  rax, ebx
    mov     rsi, [rsp]
    mov     rsi, [rsi + rax*8]
    xor     ebp, ebp
.col:
    cmp     ebp, r13d
    jge     .cold
    movsxd  rax, ebp
    mov     eax, [rsi + rax*4]
    xor     r10d, r10d
    test    eax, eax
    jz      .zc
    mov     r10d, 1
.zc:
    mov     r11d, eax
    movsxd  rax, ebp
    imul    rax, r14
    lea     rdi, [r8 + rax*4]
    mov     [rsp + 32], rdi
    test    ebx, ebx
    jnz     .norm
    test    ebp, ebp
    jnz     .norm
    mov     dword [rdi], 0
    mov     ecx, 1
.fn:
    cmp     ecx, r14d
    jge     .next
    movsxd  rdx, ecx
    mov     dword [rdi + rdx*4], -1
    inc     ecx
    jmp     .fn
.norm:
    movsxd  rax, ebp
    imul    rax, r14
    lea     rdx, [r9 + rax*4]
    mov     [rsp + 40], rdx
    mov     eax, r14d
    shl     eax, 2
    cdqe
    mov     rcx, rdi
    sub     rcx, rax
    mov     [rsp + 48], rcx
    xor     eax, eax
.c2:
    cmp     eax, r14d
    jge     .next
    cmp     eax, r10d
    jl      .sneg
    mov     edx, eax
    sub     edx, r10d
    movsxd  rdx, edx
    mov     rdi, -1
    test    ebx, ebx
    jz      .noup
    mov     rcx, [rsp + 40]
    movsxd  rcx, dword [rcx + rdx*4]
    test    ecx, ecx
    jl      .noup
    mov     rdi, rcx
.noup:
    test    ebp, ebp
    jz      .noleft
    mov     rcx, [rsp + 48]
    movsxd  rcx, dword [rcx + rdx*4]
    test    ecx, ecx
    jl      .noleft
    cmp     rcx, rdi
    jle     .noleft
    mov     rdi, rcx
.noleft:
    test    edi, edi
    jl      .sneg
    add     edi, r11d
    mov     rcx, [rsp + 32]
    movsxd  rdx, eax
    mov     [rcx + rdx*4], edi
    inc     eax
    jmp     .c2
.sneg:
    mov     rcx, [rsp + 32]
    movsxd  rdx, eax
    mov     dword [rcx + rdx*4], -1
    inc     eax
    jmp     .c2
.next:
    inc     ebp
    jmp     .col
.cold:
    mov     rax, [rsp + 56]
    mov     rdx, [rsp + 64]
    mov     [rsp + 56], rdx
    mov     [rsp + 64], rax
    inc     ebx
    jmp     .row
.rowd:
    mov     r8, [rsp + 64]
    mov     eax, r13d
    dec     eax
    movsxd  rax, eax
    imul    rax, r14
    lea     rdi, [r8 + rax*4]
    mov     ebx, -1
    xor     ecx, ecx
.res:
    cmp     ecx, r14d
    jge     .resd
    movsxd  rdx, ecx
    mov     eax, [rdi + rdx*4]
    cmp     eax, ebx
    jle     .rn
    mov     ebx, eax
.rn:
    inc     ecx
    jmp     .res
.resd:
    mov     eax, ebx
    add     rsp, 96
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
