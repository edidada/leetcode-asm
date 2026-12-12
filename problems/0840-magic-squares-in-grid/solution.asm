; LeetCode 840. Magic Squares In Grid
; int numMagicSquaresInside(int** grid, int gridSize, int* gridColSize)
;
; 枚举 3x3 子方阵：元素为 1..9 且互不相同，8 条线之和都为 15。

section .bss
align 4
cells: resd 9

section .text
global numMagicSquaresInside
numMagicSquaresInside:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, [rdx]
    xor     r14d, r14d
    xor     r15d, r15d
.rl:
    lea     eax, [r12d - 3]
    cmp     r15d, eax
    jg      .fin
    xor     ebp, ebp
.cl:
    lea     eax, [r13d - 3]
    cmp     ebp, eax
    jg      .nextr
    ; 拷贝 3x3 到 cells
    xor     ecx, ecx
.cpi:
    cmp     ecx, 3
    jge     .val
    lea     eax, [r15d + ecx]
    movsxd  rax, eax
    mov     r10, [rbx + rax*8]
    xor     edx, edx
.cpj:
    cmp     edx, 3
    jge     .cpin
    lea     eax, [ebp + edx]
    movsxd  rax, eax
    mov     r9d, [r10 + rax*4]
    lea     r8d, [rcx + rcx*2]
    add     r8d, edx
    movsxd  r8, r8d
    lea     r11, [rel cells]
    mov     [r11 + r8*4], r9d
    inc     edx
    jmp     .cpj
.cpin:
    inc     ecx
    jmp     .cpi

.val:
    lea     r11, [rel cells]
    xor     ecx, ecx
    xor     r8d, r8d           ; 掩码
.vl:
    cmp     ecx, 9
    jge     .sums
    movsxd  rax, ecx
    mov     edx, [r11 + rax*4]
    cmp     edx, 1
    jl      .nextc
    cmp     edx, 9
    jg      .nextc
    mov     eax, 1
    push    rcx
    mov     ecx, edx
    shl     eax, cl
    pop     rcx
    test    r8d, eax
    jnz     .nextc
    or      r8d, eax
    inc     ecx
    jmp     .vl
.nextc:
    inc     ebp
    jmp     .cl

.sums:
    ; 行
    mov     eax, [r11]
    add     eax, [r11 + 4]
    add     eax, [r11 + 8]
    cmp     eax, 15
    jne     .nextc
    mov     eax, [r11 + 12]
    add     eax, [r11 + 16]
    add     eax, [r11 + 20]
    cmp     eax, 15
    jne     .nextc
    mov     eax, [r11 + 24]
    add     eax, [r11 + 28]
    add     eax, [r11 + 32]
    cmp     eax, 15
    jne     .nextc
    ; 列
    mov     eax, [r11]
    add     eax, [r11 + 12]
    add     eax, [r11 + 24]
    cmp     eax, 15
    jne     .nextc
    mov     eax, [r11 + 4]
    add     eax, [r11 + 16]
    add     eax, [r11 + 28]
    cmp     eax, 15
    jne     .nextc
    mov     eax, [r11 + 8]
    add     eax, [r11 + 20]
    add     eax, [r11 + 32]
    cmp     eax, 15
    jne     .nextc
    ; 对角线
    mov     eax, [r11]
    add     eax, [r11 + 16]
    add     eax, [r11 + 32]
    cmp     eax, 15
    jne     .nextc
    mov     eax, [r11 + 8]
    add     eax, [r11 + 16]
    add     eax, [r11 + 24]
    cmp     eax, 15
    jne     .nextc
    inc     r14d
    jmp     .nextc
.nextr:
    inc     r15d
    jmp     .rl
.fin:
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