; LeetCode 1914. Cyclically Rotating a Grid
; int** rotateGrid(int** grid, int gridSize, int* gridColSize, int k,
;                  int* returnSize, int** returnColumnSizes)
;
; 逐层把环上的元素摊平到一维缓冲，整体右移 k 位（等效顺时针旋转），再写回。

section .bss
pool14: resd 4096
rowp14: resq 64
cols14: resd 64
bufA14: resd 512
bufB14: resd 512
curq14: resq 1
m14:    resd 1
n14:    resd 1
k14:    resd 1
l14:    resd 1
lay14:  resd 1
mode14: resd 1
idx14:  resd 1

section .text

; 单元格读写：eax = 行优先下标；mode14=0 读入 buf，=1 写回网格
put14:
    movsxd  rax, eax
    cmp     dword [rel mode14], 0
    jne     .wr
    mov     edx, [r14 + rax*4]
    mov     rcx, [rel curq14]
    movsxd  r9, r15d
    mov     [rcx + r9*4], edx
    inc     r15d
    ret
.wr:
    mov     rcx, [rel curq14]
    movsxd  r9, r15d
    mov     edx, [rcx + r9*4]
    mov     [r14 + rax*4], edx
    inc     r15d
    ret

; 走完当前层的一圈（上→右→下→左）
walk14:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    lea     r14, [rel pool14]
    mov     r13d, [rel n14]
    mov     ebx, [rel l14]
    mov     r15d, [rel idx14]
    mov     r12d, [rel m14]
    dec     r12d
    sub     r12d, ebx                ; bottom
    mov     r11d, r13d
    dec     r11d
    sub     r11d, ebx                ; right
    ; 上边
    mov     r8d, ebx
.s1:
    cmp     r8d, r11d
    jg      .s1d
    mov     eax, ebx
    imul    eax, r13d
    add     eax, r8d
    call    put14
    inc     r8d
    jmp     .s1
.s1d:
    ; 右边
    mov     r8d, ebx
    inc     r8d
.s2:
    cmp     r8d, r12d
    jg      .s2d
    mov     eax, r8d
    imul    eax, r13d
    add     eax, r11d
    call    put14
    inc     r8d
    jmp     .s2
.s2d:
    ; 下边
    mov     r8d, r11d
    dec     r8d
.s3:
    cmp     r8d, ebx
    jl      .s3d
    mov     eax, r12d
    imul    eax, r13d
    add     eax, r8d
    call    put14
    dec     r8d
    jmp     .s3
.s3d:
    ; 左边
    mov     r8d, r12d
    dec     r8d
.s4:
    lea     eax, [ebx + 1]
    cmp     r8d, eax
    jl      .s4d
    mov     eax, r8d
    imul    eax, r13d
    add     eax, ebx
    call    put14
    dec     r8d
    jmp     .s4
.s4d:
    mov     [rel idx14], r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global rotateGrid
rotateGrid:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp

    mov     rbx, rdi                 ; grid
    mov     r12d, esi                ; m
    mov     r13d, [rdx]              ; n
    mov     r14d, ecx                ; k
    mov     r15, r8                  ; returnSize
    mov     rbp, r9                  ; returnColumnSizes
    mov     [rel m14], r12d
    mov     [rel n14], r13d
    mov     [rel k14], r14d
    ; 复制到 pool 并设置行指针
    lea     rsi, [rel rowp14]
    xor     r8d, r8d
.cp:
    cmp     r8d, r12d
    jge     .cpd
    movsxd  r9, r8d
    mov     r10, [rbx + r9*8]
    mov     eax, r8d
    imul    eax, r13d
    movsxd  rax, eax
    lea     r11, [rel pool14]
    lea     r11, [r11 + rax*4]
    mov     [rsi + r9*8], r11
    xor     ecx, ecx
.cpr:
    cmp     ecx, r13d
    jge     .cprd
    movsxd  rdx, ecx
    mov     eax, [r10 + rdx*4]
    mov     [r11 + rdx*4], eax
    inc     ecx
    jmp     .cpr
.cprd:
    inc     r8d
    jmp     .cp
.cpd:
    ; 层数
    mov     r8d, r12d
    cmp     r13d, r8d
    cmovl   r8d, r13d
    shr     r8d, 1
    mov     [rel lay14], r8d
    mov     dword [rel l14], 0
.ly:
    mov     eax, [rel lay14]
    mov     ecx, [rel l14]
    cmp     ecx, eax
    jge     .lyd
    ; 摊平
    mov     dword [rel mode14], 0
    mov     dword [rel idx14], 0
    lea     rax, [rel bufA14]
    mov     [rel curq14], rax
    call    walk14
    ; 旋转 bufA -> bufB
    mov     r9d, [rel idx14]
    test    r9d, r9d
    jz      .ly
    mov     eax, [rel k14]
    xor     edx, edx
    div     r9d
    mov     r10d, edx                ; kk = k % L
    lea     r11, [rel bufA14]
    lea     rdi, [rel bufB14]
    xor     r8d, r8d
.rot:
    cmp     r8d, r9d
    jge     .rotd
    mov     eax, r8d
    add     eax, r10d
    xor     edx, edx
    div     r9d
    movsxd  rax, r8d
    mov     ecx, [r11 + rax*4]
    movsxd  rdx, edx
    mov     [rdi + rdx*4], ecx
    inc     r8d
    jmp     .rot
.rotd:
    ; 写回
    mov     dword [rel mode14], 1
    mov     dword [rel idx14], 0
    lea     rax, [rel bufB14]
    mov     [rel curq14], rax
    call    walk14
    inc     dword [rel l14]
    jmp     .ly
.lyd:
    ; 输出信息
    mov     [r15], r12d
    lea     rcx, [rel cols14]
    xor     edx, edx
.cl:
    cmp     edx, r12d
    jge     .cld
    movsxd  rax, edx
    mov     [rcx + rax*4], r13d
    inc     edx
    jmp     .cl
.cld:
    mov     [rbp], rcx
    lea     rax, [rel rowp14]

    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
