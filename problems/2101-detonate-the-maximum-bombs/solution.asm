; LeetCode 2101. Detonate the Maximum Bombs
; int maximumDetonation(int** bombs, int bombsSize, int* bombsColSize)
;
; 以每个炸弹为起点做 BFS：i 能引爆 j 当且仅当 (dx^2+dy^2) <= r_i^2，取可达数的最大值。

section .bss
vis01:  resd 128
q01:    resd 128
row01:  resq 1
xu01:   resd 1
yu01:   resd 1
r201:   resq 1
v01:    resd 1
head01: resd 1
tail01: resd 1
cnt01:  resd 1

section .text
global maximumDetonation
maximumDetonation:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    xor     r13d, r13d               ; i
    xor     r14d, r14d               ; best
.outer:
    cmp     r13d, r12d
    jge     .done
    lea     rcx, [rel vis01]
    xor     edx, edx
.cv:
    cmp     edx, r12d
    jge     .cvd
    movsxd  rax, edx
    mov     dword [rcx + rax*4], 0
    inc     edx
    jmp     .cv
.cvd:
    movsxd  rax, r13d
    mov     dword [rcx + rax*4], 1
    lea     rcx, [rel q01]
    mov     [rcx], r13d
    mov     dword [rel head01], 0
    mov     dword [rel tail01], 1
    mov     dword [rel cnt01], 1
.bfs:
    mov     eax, [rel head01]
    cmp     eax, [rel tail01]
    jge     .bfsd
    lea     rcx, [rel q01]
    movsxd  rdx, eax
    mov     r15d, [rcx + rdx*4]
    inc     eax
    mov     [rel head01], eax
    movsxd  rdx, r15d
    mov     rax, [rbx + rdx*8]
    mov     [rel row01], rax
    mov     ecx, [rax]
    mov     [rel xu01], ecx
    mov     ecx, [rax + 4]
    mov     [rel yu01], ecx
    movsxd  rcx, dword [rax + 8]
    imul    rcx, rcx
    mov     [rel r201], rcx
    mov     dword [rel v01], 0
.inner:
    mov     eax, [rel v01]
    cmp     eax, r12d
    jge     .bfs
    movsxd  rdx, eax
    lea     r8, [rel vis01]
    cmp     dword [r8 + rdx*4], 0
    jne     .nextv
    mov     rax, [rbx + rdx*8]
    movsxd  r9, dword [rax]
    movsxd  r10, dword [rel xu01]
    sub     r9, r10
    imul    r9, r9
    movsxd  r11, dword [rax + 4]
    movsxd  r10, dword [rel yu01]
    sub     r11, r10
    imul    r11, r11
    add     r9, r11
    cmp     r9, [rel r201]
    jg      .nextv
    mov     dword [r8 + rdx*4], 1
    lea     r8, [rel q01]
    movsxd  rdx, dword [rel tail01]
    mov     eax, [rel v01]
    mov     [r8 + rdx*4], eax
    inc     dword [rel tail01]
    inc     dword [rel cnt01]
.nextv:
    inc     dword [rel v01]
    jmp     .inner
.bfsd:
    mov     eax, [rel cnt01]
    cmp     eax, r14d
    jle     .nx
    mov     r14d, eax
.nx:
    inc     r13d
    jmp     .outer
.done:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
