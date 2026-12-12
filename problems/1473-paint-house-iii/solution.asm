; LeetCode 1473. Paint House III
; int minCost(int* houses, int housesSize, int** cost, int costSize,
;             int* costColSize, int m, int n, int target)
;
; dp[color][groups] 逐行滚动：同色沿用 dp[c][g]，换色取其它颜色 dp[c'][g-1] 的最小值。

section .bss
prev73: resd 2400
cur73:  resd 2400

section .text
global minCost
minCost:
    push    rbp
    mov     rbp, rsp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 64

    mov     rbx, rdi                 ; houses
    mov     r12, rdx                 ; cost
    mov     [rsp+8], r9d             ; m
    mov     eax, [rbp+16]
    mov     [rsp], eax               ; n
    mov     eax, [rbp+24]
    mov     [rsp+4], eax             ; target
    lea     r13, [rel prev73]
    lea     r14, [rel cur73]

    mov     r8d, 103
    mov     eax, [rsp]
    inc     eax
    imul    r8d, eax
    mov     r9d, 1000000000
    xor     ecx, ecx
.zi:
    cmp     ecx, r8d
    jge     .zid
    movsxd  rax, ecx
    mov     [r13 + rax*4], r9d
    mov     [r14 + rax*4], r9d
    inc     ecx
    jmp     .zi
.zid:
    mov     eax, [rbx]
    mov     [rsp+36], eax
    mov     dword [rsp+16], 1
.c0:
    mov     ecx, [rsp+16]
    cmp     ecx, [rsp]
    jg      .c0d
    mov     eax, [rsp+36]
    test    eax, eax
    jz      .f0
    cmp     ecx, eax
    jne     .c0n
    mov     edx, ecx
    imul    edx, 103
    add     edx, 1
    movsxd  rdx, edx
    mov     dword [r13 + rdx*4], 0
    jmp     .c0n
.f0:
    mov     rdx, [r12]
    movsxd  rax, ecx
    mov     edx, [rdx + rax*4 - 4]
    mov     eax, ecx
    imul    eax, 103
    add     eax, 1
    movsxd  rax, eax
    mov     [r13 + rax*4], edx
.c0n:
    inc     dword [rsp+16]
    jmp     .c0
.c0d:
    mov     dword [rsp+12], 1
.row:
    mov     eax, [rsp+12]
    cmp     eax, [rsp+8]
    jge     .rowd
    mov     r8d, 103
    mov     eax, [rsp]
    inc     eax
    imul    r8d, eax
    mov     r9d, 1000000000
    xor     ecx, ecx
.zc:
    cmp     ecx, r8d
    jge     .zcd
    movsxd  rax, ecx
    mov     [r14 + rax*4], r9d
    inc     ecx
    jmp     .zc
.zcd:
    movsxd  rax, dword [rsp+12]
    mov     eax, [rbx + rax*4]
    mov     [rsp+36], eax
    mov     dword [rsp+16], 1
.colx:
    mov     ecx, [rsp+16]
    cmp     ecx, [rsp]
    jg      .colxd
    mov     eax, [rsp+36]
    test    eax, eax
    jz      .costfree
    cmp     ecx, eax
    jne     .colxn
    mov     dword [rsp+32], 0
    jmp     .haveadd
.costfree:
    movsxd  rax, dword [rsp+12]
    mov     rdx, [r12 + rax*8]
    movsxd  rax, ecx
    mov     eax, [rdx + rax*4 - 4]
    mov     [rsp+32], eax
.haveadd:
    mov     dword [rsp+20], 1
.grp:
    mov     edx, [rsp+20]
    cmp     edx, [rsp+4]
    jg      .grpd
    mov     eax, ecx
    imul    eax, 103
    add     eax, edx
    movsxd  rax, eax
    mov     r8d, [r13 + rax*4]
    mov     dword [rsp+24], 1
.c2:
    mov     eax, [rsp+24]
    cmp     eax, [rsp]
    jg      .c2d
    cmp     eax, ecx
    je      .c2n
    mov     edx, eax
    imul    edx, 103
    add     edx, [rsp+20]
    dec     edx
    movsxd  rdx, edx
    mov     edx, [r13 + rdx*4]
    cmp     edx, r8d
    jge     .c2n
    mov     r8d, edx
.c2n:
    inc     dword [rsp+24]
    jmp     .c2
.c2d:
    cmp     r8d, 1000000000
    jge     .grpn
    add     r8d, [rsp+32]
    mov     eax, ecx
    imul    eax, 103
    add     eax, [rsp+20]
    movsxd  rax, eax
    mov     [r14 + rax*4], r8d
.grpn:
    inc     dword [rsp+20]
    jmp     .grp
.grpd:
.colxn:
    inc     dword [rsp+16]
    jmp     .colx
.colxd:
    mov     rax, r13
    mov     r13, r14
    mov     r14, rax
    inc     dword [rsp+12]
    jmp     .row
.rowd:
    mov     r9d, 1000000000
    mov     dword [rsp+16], 1
.ans:
    mov     ecx, [rsp+16]
    cmp     ecx, [rsp]
    jg      .ansd
    mov     eax, ecx
    imul    eax, 103
    add     eax, [rsp+4]
    movsxd  rax, eax
    mov     eax, [r13 + rax*4]
    cmp     eax, r9d
    jge     .ansn
    mov     r9d, eax
.ansn:
    inc     dword [rsp+16]
    jmp     .ans
.ansd:
    mov     eax, r9d
    cmp     eax, 1000000000
    jl      .ret
    mov     eax, -1
.ret:
    add     rsp, 64
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
