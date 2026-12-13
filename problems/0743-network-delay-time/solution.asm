; 743. Network Delay Time
; int networkDelayTime(int **times, int timesSize, int *timesColSize, int n, int k)
; 邻接矩阵上跑 O(n^2) 的 Dijkstra，返回最远距离；有不可达点返回 -1。
default rel
section .bss
align 32
mat743: resd 10201
d743:   resd 101
vis743: resd 101
section .text
global networkDelayTime
networkDelayTime:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, ecx
    mov     r15d, r8d
    lea     rbx, [rel mat743]
    mov     ecx, r14d
    imul    ecx, r14d
    mov     eax, 100000000
.zm:
    mov     [rbx + rcx*4 - 4], eax
    dec     ecx
    jnz     .zm
    xor     ecx, ecx
.zdiag:
    cmp     ecx, r14d
    jge     .zd
    mov     eax, ecx
    imul    eax, r14d
    add     eax, ecx
    movsxd  rax, eax
    mov     dword [rbx + rax*4], 0
    inc     ecx
    jmp     .zdiag
.zd:
    xor     ecx, ecx
.fill:
    cmp     ecx, r13d
    jge     .fild
    movsxd  rax, ecx
    mov     rdx, [r12 + rax*8]
    mov     eax, [rdx]
    dec     eax
    mov     esi, [rdx + 4]
    dec     esi
    imul    eax, r14d
    add     eax, esi
    movsxd  rax, eax
    mov     esi, [rdx + 8]
    mov     [rbx + rax*4], esi
    inc     ecx
    jmp     .fill
.fild:
    lea     rbp, [rel d743]
    mov     ecx, r14d
    mov     eax, 100000000
.zdd:
    mov     [rbp + rcx*4 - 4], eax
    dec     ecx
    jnz     .zdd
    lea     rdi, [rel vis743]
    mov     ecx, r14d
.zv:
    mov     dword [rdi + rcx*4 - 4], 0
    dec     ecx
    jnz     .zv
    mov     eax, r15d
    dec     eax
    movsxd  rax, eax
    mov     dword [rbp + rax*4], 0
    mov     r8d, 0
.out:
    cmp     r8d, r14d
    jge     .outd
    mov     r9d, -1
    mov     r10d, 100000000
    xor     ecx, ecx
.pk:
    cmp     ecx, r14d
    jge     .pkd
    movsxd  rax, ecx
    cmp     dword [rdi + rax*4], 0
    jne     .pkn
    mov     edx, [rbp + rax*4]
    cmp     edx, r10d
    jge     .pkn
    mov     r10d, edx
    mov     r9d, ecx
.pkn:
    inc     ecx
    jmp     .pk
.pkd:
    cmp     r9d, 0
    jl      .outd
    movsxd  rax, r9d
    mov     dword [rdi + rax*4], 1
    mov     r11d, r9d
    imul    r11d, r14d
    xor     ecx, ecx
.rl:
    cmp     ecx, r14d
    jge     .rld
    movsxd  rax, ecx
    cmp     dword [rdi + rax*4], 0
    jne     .rln
    mov     edx, r11d
    add     edx, ecx
    movsxd  rdx, edx
    mov     edx, [rbx + rdx*4]
    cmp     edx, 100000000
    je      .rln
    add     edx, r10d
    movsxd  rax, ecx
    cmp     edx, [rbp + rax*4]
    jge     .rln
    mov     [rbp + rax*4], edx
.rln:
    inc     ecx
    jmp     .rl
.rld:
    inc     r8d
    jmp     .out
.outd:
    xor     ecx, ecx
    xor     r9d, r9d
.mx:
    cmp     ecx, r14d
    jge     .mxd
    movsxd  rax, ecx
    mov     eax, [rbp + rax*4]
    cmp     eax, 100000000
    je      .neg
    cmp     eax, r9d
    jle     .mxn
    mov     r9d, eax
.mxn:
    inc     ecx
    jmp     .mx
.neg:
    mov     eax, -1
    jmp     .ret
.mxd:
    mov     eax, r9d
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits