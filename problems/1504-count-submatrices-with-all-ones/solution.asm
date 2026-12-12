; LeetCode 1504. Count Submatrices With All Ones
; int numSubmat(int** mat, int matSize, int* matColSize)
;
; 逐行累计每列的连续 1 高度，再对每行枚举左右端点累加最小高度。

section .bss
h1504: resd 205

section .text
global numSubmat
numSubmat:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, [rdx]              ; 列数
    lea     r14, [rel h1504]
    mov     ecx, r13d
    xor     eax, eax
.zh:
    test    ecx, ecx
    jz      .zhd
    dec     ecx
    movsxd  rdx, ecx
    mov     [r14 + rdx*4], eax
    jmp     .zh
.zhd:
    xor     r15d, r15d               ; 答案
    xor     r8d, r8d                 ; 行
.row:
    cmp     r8d, r12d
    jge     .rowd
    movsxd  rax, r8d
    mov     rdx, [rbx + rax*8]
    xor     ecx, ecx
.up:
    cmp     ecx, r13d
    jge     .upd
    movsxd  rax, ecx
    mov     esi, [rdx + rax*4]
    test    esi, esi
    jz      .clr
    inc     dword [r14 + rax*4]
    jmp     .upn
.clr:
    mov     dword [r14 + rax*4], 0
.upn:
    inc     ecx
    jmp     .up
.upd:
    xor     ecx, ecx                 ; 左端点
.c1:
    cmp     ecx, r13d
    jge     .c1d
    mov     r9d, 0x7FFFFFFF          ; 最小高度
    mov     edx, ecx
.c2:
    cmp     edx, r13d
    jge     .c2d
    movsxd  rax, edx
    mov     eax, [r14 + rax*4]
    cmp     eax, r9d
    jge     .c2n
    mov     r9d, eax
.c2n:
    test    r9d, r9d
    jz      .c2d
    add     r15d, r9d
    inc     edx
    jmp     .c2
.c2d:
    inc     ecx
    jmp     .c1
.c1d:
    inc     r8d
    jmp     .row
.rowd:
    mov     eax, r15d
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
