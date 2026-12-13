; LeetCode 289. Game of Life
; void gameOfLife(int **board, int boardSize, int *boardColSize)
;
; 位编码原地更新：bit0 存原状态，bit1 存新状态，最后整体右移一位。

default rel

section .text

global gameOfLife
gameOfLife:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, [rdx]
    xor     ebx, ebx
.row:
    cmp     ebx, r13d
    jge     .rowd
    xor     ebp, ebp
.col:
    cmp     ebp, r14d
    jge     .cold
    xor     r15d, r15d
    mov     r8d, -1
.di:
    cmp     r8d, 1
    jg      .did
    mov     r9d, -1
.dj:
    cmp     r9d, 1
    jg      .djd
    mov     eax, r8d
    or      eax, r9d
    jz      .djn
    lea     eax, [rbx + r8]
    test    eax, eax
    js      .djn
    cmp     eax, r13d
    jge     .djn
    lea     edx, [rbp + r9]
    test    edx, edx
    js      .djn
    cmp     edx, r14d
    jge     .djn
    mov     r10, [r12 + rax*8]
    mov     ecx, [r10 + rdx*4]
    and     ecx, 1
    add     r15d, ecx
.djn:
    inc     r9d
    jmp     .dj
.djd:
    inc     r8d
    jmp     .di
.did:
    mov     rax, [r12 + rbx*8]
    mov     ecx, [rax + rbp*4]
    mov     edx, ecx
    and     edx, 1
    test    edx, edx
    jz      .dead
    cmp     r15d, 2
    jl      .store
    cmp     r15d, 3
    jg      .store
    or      ecx, 2
    jmp     .store
.dead:
    cmp     r15d, 3
    jne     .store
    or      ecx, 2
.store:
    mov     [rax + rbp*4], ecx
    inc     ebp
    jmp     .col
.cold:
    inc     ebx
    jmp     .row
.rowd:
    xor     ebx, ebx
.sr:
    cmp     ebx, r13d
    jge     .sd
    xor     ebp, ebp
.sc:
    cmp     ebp, r14d
    jge     .scd
    mov     rax, [r12 + rbx*8]
    mov     ecx, [rax + rbp*4]
    shr     ecx, 1
    mov     [rax + rbp*4], ecx
    inc     ebp
    jmp     .sc
.scd:
    inc     ebx
    jmp     .sr
.sd:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
