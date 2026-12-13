; LeetCode 764. Largest Plus Sign
; int orderOfLargestPlusSign(int n, int **mines, int minesSize, int *minesColSize)
;
; 先建 0/1 网格，再分别求行方向与列方向的连续 1 长度（各自取两端的较小值），
; 最后对所有格子取 min(行, 列) 的最大值，即为最大加号阶数。

default rel

section .bss
g764: resb 250000
h764: resd 250000
v764: resd 250000

section .text

global orderOfLargestPlusSign
orderOfLargestPlusSign:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi
    mov     rbx, rsi
    mov     ebp, edx
    lea     r13, [g764]
    lea     r14, [h764]
    lea     r15, [v764]
    mov     ecx, r12d
    imul    ecx, ecx
    mov     rdi, r13
    mov     al, 1
    rep     stosb
    xor     ecx, ecx
.mine:
    cmp     ecx, ebp
    jge     .mined
    mov     rax, [rbx + rcx*8]
    mov     edx, [rax]
    mov     esi, [rax + 4]
    imul    edx, r12d
    add     edx, esi
    mov     byte [r13 + rdx], 0
    inc     ecx
    jmp     .mine
.mined:
    xor     r8d, r8d
.row:
    cmp     r8d, r12d
    jge     .rowd
    mov     r9d, r8d
    imul    r9d, r12d
    xor     edx, edx
    xor     ecx, ecx
.rl:
    cmp     ecx, r12d
    jge     .rld
    mov     eax, r9d
    add     eax, ecx
    cmp     byte [r13 + rax], 0
    je      .rz
    inc     edx
    jmp     .rs
.rz:
    xor     edx, edx
.rs:
    mov     [r14 + rax*4], edx
    inc     ecx
    jmp     .rl
.rld:
    xor     edx, edx
    mov     ecx, r12d
    dec     ecx
.rr:
    test    ecx, ecx
    js      .rrd
    mov     eax, r9d
    add     eax, ecx
    cmp     byte [r13 + rax], 0
    je      .rz2
    inc     edx
    jmp     .rs2
.rz2:
    xor     edx, edx
.rs2:
    mov     esi, [r14 + rax*4]
    cmp     edx, esi
    jge     .rs3
    mov     [r14 + rax*4], edx
.rs3:
    dec     ecx
    jmp     .rr
.rrd:
    inc     r8d
    jmp     .row
.rowd:
    xor     ecx, ecx
.col:
    cmp     ecx, r12d
    jge     .cold
    xor     edx, edx
    xor     r8d, r8d
.cu:
    cmp     r8d, r12d
    jge     .cud
    mov     eax, r8d
    imul    eax, r12d
    add     eax, ecx
    cmp     byte [r13 + rax], 0
    je      .cz
    inc     edx
    jmp     .cs
.cz:
    xor     edx, edx
.cs:
    mov     [r15 + rax*4], edx
    inc     r8d
    jmp     .cu
.cud:
    xor     edx, edx
    mov     r8d, r12d
    dec     r8d
.cd2:
    test    r8d, r8d
    js      .cdd
    mov     eax, r8d
    imul    eax, r12d
    add     eax, ecx
    cmp     byte [r13 + rax], 0
    je      .cz2
    inc     edx
    jmp     .cs2
.cz2:
    xor     edx, edx
.cs2:
    mov     esi, [r15 + rax*4]
    cmp     edx, esi
    jge     .cs3
    mov     [r15 + rax*4], edx
.cs3:
    dec     r8d
    jmp     .cd2
.cdd:
    inc     ecx
    jmp     .col
.cold:
    xor     eax, eax
    mov     ecx, r12d
    imul    ecx, r12d
    xor     edx, edx
.best:
    cmp     edx, ecx
    jge     .bestd
    mov     r8d, [r14 + rdx*4]
    mov     r9d, [r15 + rdx*4]
    cmp     r9d, r8d
    jge     .bm
    mov     r8d, r9d
.bm:
    cmp     r8d, eax
    jle     .bn
    mov     eax, r8d
.bn:
    inc     edx
    jmp     .best
.bestd:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
