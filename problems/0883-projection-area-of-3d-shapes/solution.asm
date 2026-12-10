; LeetCode 883. Projection Area of 3D Shapes
; int projectionArea(int** grid, int gridSize, int* gridColSize)
;
; 俯视图：每个非零格贡献 1；正视图：每行最大值之和；侧视图：每列最大值之和。

%define MAXN 60

section .bss
align 4
colmax: resd MAXN

section .text
global projectionArea
projectionArea:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi          ; n
    mov     r13d, [rdx]        ; n（方形）
    xor     r14d, r14d         ; 总面积

    lea     rdi, [rel colmax]
    xor     eax, eax
    xor     ecx, ecx
.cc:
    cmp     ecx, r13d
    jge     .ccd
    mov     [rdi + rcx*4], eax
    inc     ecx
    jmp     .cc
.ccd:
    xor     r15d, r15d         ; 行
.row:
    cmp     r15d, r12d
    jge     .done
    xor     ebp, ebp           ; 行最大值
    xor     ecx, ecx
.col:
    cmp     ecx, r13d
    jge     .rowd
    movsxd  rax, r15d
    mov     rsi, [rbx + rax*8]
    movsxd  rax, ecx
    mov     edx, [rsi + rax*4]
    test    edx, edx
    jz      .nonzero
    inc     r14d               ; 俯视图
.nonzero:
    cmp     edx, ebp
    jle     .nbm
    mov     ebp, edx
.nbm:
    lea     rdi, [rel colmax]
    movsxd  rax, ecx
    mov     r8d, [rdi + rax*4]
    cmp     edx, r8d
    jle     .ncm
    mov     [rdi + rax*4], edx
.ncm:
    inc     ecx
    jmp     .col
.rowd:
    add     r14d, ebp          ; 正视图
    inc     r15d
    jmp     .row
.done:
    lea     rdi, [rel colmax]
    xor     ecx, ecx
.colsum:
    cmp     ecx, r13d
    jge     .sumd
    movsxd  rax, ecx
    add     r14d, [rdi + rax*4]
    inc     ecx
    jmp     .colsum
.sumd:
    mov     eax, r14d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits