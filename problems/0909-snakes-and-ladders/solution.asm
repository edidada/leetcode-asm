; 909. Snakes and Ladders
; int snakesAndLadders(int **board, int boardSize, int *boardColSize)
; 先按蛇形编号把每格映射成"下一格"，再 BFS 求最少掷骰次数。
default rel
section .bss
align 32
nxt909:  resd 401
dist909: resd 401
q909:    resd 401
section .text
global snakesAndLadders
snakesAndLadders:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    lea     rbx, [rel nxt909]
    mov     eax, r13d
    imul    eax, r13d
    mov     r14d, eax
    mov     ecx, 1
.cp:
    cmp     ecx, r14d
    jg      .cpd
    mov     eax, ecx
    dec     eax
    xor     edx, edx
    div     r13d
    mov     r8d, edx
    test    eax, 1
    jz      .even
    mov     r9d, r13d
    dec     r9d
    sub     r9d, r8d
    jmp     .havec
.even:
    mov     r9d, r8d
.havec:
    mov     r10d, r13d
    dec     r10d
    sub     r10d, eax
    movsxd  r10, r10d
    mov     r11, [r12 + r10*8]
    movsxd  r9, r9d
    mov     eax, [r11 + r9*4]
    cmp     eax, -1
    jne     .hasval
    mov     eax, ecx
.hasval:
    movsxd  r8, ecx
    mov     [rbx + r8*4], eax
    inc     ecx
    jmp     .cp
.cpd:
    lea     rbp, [rel dist909]
    lea     r15, [rel q909]
    mov     ecx, r14d
    inc     ecx
    mov     eax, -1
.zd:
    mov     [rbp + rcx*4 - 4], eax
    dec     ecx
    jnz     .zd
    mov     dword [rbp + 4], 0
    mov     dword [r15], 1
    xor     r8d, r8d
    mov     r9d, 1
.bf:
    cmp     r8d, r9d
    jge     .bfd
    movsxd  rax, r8d
    mov     r10d, [r15 + rax*4]
    inc     r8d
    cmp     r10d, r14d
    je      .bfd
    movsxd  rax, r10d
    mov     r11d, [rbp + rax*4]
    mov     ecx, 1
.st:
    mov     esi, r10d
    add     esi, ecx
    cmp     esi, r14d
    jg      .bf
    movsxd  rax, esi
    mov     esi, [rbx + rax*4]
    movsxd  rdx, esi
    cmp     dword [rbp + rdx*4], -1
    jne     .stn
    mov     eax, r11d
    inc     eax
    mov     [rbp + rdx*4], eax
    movsxd  rax, r9d
    mov     [r15 + rax*4], esi
    inc     r9d
.stn:
    inc     ecx
    cmp     ecx, 6
    jle     .st
    jmp     .bf
.bfd:
    movsxd  rax, r14d
    mov     eax, [rbp + rax*4]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits