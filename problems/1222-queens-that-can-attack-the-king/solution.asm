; LeetCode 1222. Queens That Can Attack the King
; int** queensAttacktheKing(int** queens, int queensSize, int* queensColSize, int* king,
;                           int kingSize, int* returnSize, int** returnColumnSizes)
;
; 8x8 棋盘标记皇后，从国王位置沿 8 个方向逐格扫描，遇到的第一个皇后即为答案。

extern malloc

section .bss
align 8
qk_board: resb 72
qk_buf:   resd 40

section .data
qk_dr: db -1,-1,-1,0,0,1,1,1
qk_dc: db -1,0,1,-1,1,-1,0,1

section .text
global queensAttacktheKing
queensAttacktheKing:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi                  ; queens
    mov     r12d, esi                 ; queensSize
    mov     [rsp], rdx                ; queensColSize（未用）
    mov     [rsp + 8], rcx            ; king
    mov     [rsp + 16], r9            ; returnSize
    mov     rax, [rsp + 96]           ; 第 7 个参数 returnColumnSizes
    mov     [rsp + 24], rax

    ; 清空棋盘
    lea     rdi, [rel qk_board]
    mov     ecx, 72
    xor     eax, eax
    rep stosb

    ; 标记皇后
    xor     ebp, ebp
.q1:
    cmp     ebp, r12d
    jge     .q1d
    movsxd  rax, ebp
    mov     rax, [rbx + rax*8]
    mov     ecx, [rax]
    mov     edx, [rax + 4]
    shl     ecx, 3
    add     ecx, edx
    movsxd  rcx, ecx
    lea     rdi, [rel qk_board]
    mov     byte [rdi + rcx], 1
    inc     ebp
    jmp     .q1
.q1d:
    mov     rax, [rsp + 8]
    mov     r12d, [rax]               ; 王行
    mov     r13d, [rax + 4]           ; 王列
    xor     r14d, r14d                ; 答案个数

    xor     r15d, r15d                ; 方向序号
.dir:
    cmp     r15d, 8
    jge     .dird
    lea     rax, [rel qk_dr]
    movsxd  rcx, r15d
    movsx   r8, byte [rax + rcx]
    lea     rax, [rel qk_dc]
    movsx   r9, byte [rax + rcx]
    mov     ebx, r12d
    mov     ebp, r13d
.step:
    add     ebx, r8d
    add     ebp, r9d
    cmp     ebx, 0
    jl      .nextdir
    cmp     ebx, 8
    jge     .nextdir
    cmp     ebp, 0
    jl      .nextdir
    cmp     ebp, 8
    jge     .nextdir
    mov     eax, ebx
    shl     eax, 3
    add     eax, ebp
    cdqe
    lea     rdi, [rel qk_board]
    cmp     byte [rdi + rax], 0
    je      .step
    lea     rdi, [rel qk_buf]
    mov     edx, r14d
    shl     edx, 3
    movsxd  rdx, edx
    add     rdi, rdx
    mov     [rdi], ebx
    mov     [rdi + 4], ebp
    inc     r14d
.nextdir:
    inc     r15d
    jmp     .dir
.dird:
    mov     edi, r14d
    shl     edi, 3
    call    malloc wrt ..plt
    mov     r12, rax
    mov     edi, r14d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     r13, rax
    xor     ecx, ecx
.o1:
    cmp     ecx, r14d
    jge     .o1d
    mov     eax, ecx
    shl     eax, 3
    cdqe
    lea     rdi, [rel qk_buf]
    add     rdi, rax
    movsxd  rdx, ecx
    mov     [r12 + rdx*8], rdi
    mov     dword [r13 + rdx*4], 2
    inc     ecx
    jmp     .o1
.o1d:
    mov     rcx, [rsp + 16]
    mov     [rcx], r14d
    mov     rcx, [rsp + 24]
    mov     [rcx], r13
    mov     rax, r12
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
