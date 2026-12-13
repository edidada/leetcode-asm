; 909. Snakes and Ladders
; int snakesAndLadders(int **board, int boardSize)
; BFS 1..n*n，每步投 1..6；蛇梯映射按 (r=(v-1)/n, pos=(v-1)%n, 奇数行 c=n-1-pos, 行 n-1-r) 取值。
default rel
section .bss
align 32
ds909: resd 1024
q909:  resd 1024
section .text
global snakesAndLadders
snakesAndLadders:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12, rdi
    mov     r13d, esi
    mov     eax, r13d
    imul    eax, r13d
    mov     r14d, eax
    lea     rbx, [rel ds909]
    lea     rbp, [rel q909]
    xor     ecx, ecx
.z:
    cmp     ecx, r14d
    jg      .zd
    mov     dword [rbx + rcx*4], -1
    inc     ecx
    jmp     .z
.zd:
    mov     dword [rbx + 4], 0
    mov     dword [rbp], 1
    mov     r15, 1
    xor     r8d, r8d
.bfs:
    cmp     r8, r15
    jge     .none
    movsxd  rax, r8d
    mov     r9d, [rbp + rax*4]
    inc     r8d
    movsxd  rax, r9d
    mov     r10d, [rbx + rax*4]
    lea     r11d, [r10d + 1]
    mov     ecx, 1
.nb:
    cmp     ecx, 6
    jg      .bfs
    lea     edx, [r9d + ecx]
    cmp     edx, r14d
    jg      .bfs
    movsxd  rax, edx
    cmp     dword [rbx + rax*4], -1
    jne     .nb2
    mov     r9d, edx
    mov     eax, edx
    dec     eax
    xor     edx, edx
    div     r13d
    mov     edi, eax
    mov     esi, edx
    test    edi, 1
    je      .even
    mov     eax, r13d
    dec     eax
    sub     eax, esi
    mov     esi, eax
.even:
    mov     eax, r13d
    dec     eax
    sub     eax, edi
    movsxd  rax, eax
    mov     rax, [r12 + rax*8]
    movsxd  rsi, esi
    mov     eax, [rax + rsi*4]
    mov     edx, r9d
    cmp     eax, -1
    je      .nb3
    mov     edx, eax
.nb3:
    movsxd  rax, edx
    cmp     dword [rbx + rax*4], -1
    jne     .nb2
    mov     [rbx + rax*4], r11d
    mov     [rbp + r15*4], edx
    inc     r15
    cmp     edx, r14d
    jne     .nb2
    mov     eax, r11d
    jmp     .ret
.nb2:
    inc     ecx
    jmp     .nb
.none:
    mov     eax, -1
.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits