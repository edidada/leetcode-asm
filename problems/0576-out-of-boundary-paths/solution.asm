; LeetCode 576. Out of Boundary Paths
; int findPaths(int m, int n, int maxMove, int startRow, int startColumn)
; 滚动二维 DP：每步把格内路径数向四个方向传播，越界分量累加，结果模 1e9+7。
;
; System V AMD64 ABI: edi = m, esi = n, edx = maxMove, ecx = startRow, r8d = startColumn

default rel

section .text
global findPaths
findPaths:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40
    mov     [rsp + 16], edi
    mov     [rsp + 20], esi
    mov     [rsp + 24], edx
    mov     [rsp + 28], ecx
    mov     [rsp + 32], r8d
    lea     r12, [rel a576]
    lea     r13, [rel b576]
    mov     eax, [rsp + 16]
    imul    eax, [rsp + 20]
    mov     ecx, eax
    mov     rdi, r12
    xor     eax, eax
.z1:
    mov     [rdi], eax
    add     rdi, 4
    dec     ecx
    jnz     .z1
    mov     eax, [rsp + 16]
    imul    eax, [rsp + 20]
    mov     ecx, eax
    mov     rdi, r13
    xor     eax, eax
.z2:
    mov     [rdi], eax
    add     rdi, 4
    dec     ecx
    jnz     .z2
    mov     eax, [rsp + 28]
    imul    eax, [rsp + 20]
    add     eax, [rsp + 32]
    movsxd  rax, eax
    mov     dword [r12 + rax*4], 1
    xor     r14d, r14d
    xor     r15d, r15d
    mov     r11d, 1000000007
.step:
    cmp     r15d, [rsp + 24]
    jge     .done
    mov     eax, [rsp + 16]
    imul    eax, [rsp + 20]
    mov     ecx, eax
    mov     rdi, r13
    xor     eax, eax
.cb:
    mov     [rdi], eax
    add     rdi, 4
    dec     ecx
    jnz     .cb
    xor     ebx, ebx
.row:
    cmp     ebx, [rsp + 16]
    jge     .rowd
    xor     ebp, ebp
.col:
    cmp     ebp, [rsp + 20]
    jge     .cold
    mov     eax, ebx
    imul    eax, [rsp + 20]
    add     eax, ebp
    movsxd  r10, eax
    mov     r8d, [r12 + r10*4]
    test    r8d, r8d
    jz      .nextcol
    xor     r9d, r9d
.dir:
    cmp     r9d, 4
    jge     .nextcol
    mov     eax, ebx
    mov     edx, ebp
    cmp     r9d, 1
    je      .k1
    cmp     r9d, 2
    je      .k2
    cmp     r9d, 3
    je      .k3
    dec     eax
    jmp     .chk
.k1:
    inc     eax
    jmp     .chk
.k2:
    dec     edx
    jmp     .chk
.k3:
    inc     edx
.chk:
    test    eax, eax
    js      .out
    cmp     eax, [rsp + 16]
    jge     .out
    test    edx, edx
    js      .out
    cmp     edx, [rsp + 20]
    jge     .out
    imul    eax, [rsp + 20]
    add     eax, edx
    movsxd  rax, eax
    mov     r10d, [r13 + rax*4]
    add     r10d, r8d
    cmp     r10d, r11d
    jl      .st
    sub     r10d, r11d
.st:
    mov     [r13 + rax*4], r10d
    jmp     .dirn
.out:
    add     r14, r8
.dirn:
    inc     r9d
    jmp     .dir
.nextcol:
    inc     ebp
    jmp     .col
.cold:
    inc     ebx
    jmp     .row
.rowd:
    mov     rax, r12
    mov     r12, r13
    mov     r13, rax
    inc     r15d
    jmp     .step
.done:
    mov     rax, r14
    mov     ecx, 1000000007
    xor     edx, edx
    div     rcx
    mov     rax, rdx
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
a576: resd 2601
b576: resd 2601

section .note.GNU-stack noalloc noexec nowrite progbits
