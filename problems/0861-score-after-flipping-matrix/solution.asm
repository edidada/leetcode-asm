; LeetCode 861. Score After Flipping Matrix
; int matrixScore(int** grid, int gridSize, int* gridColSize)
;
; 首先通过翻转行保证第一列全为 1；然后每列统计 1 的个数，
; 取 max(ones, rows-ones)，乘以 2^(cols-1-j)。

section .text
global matrixScore
matrixScore:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi          ; rows
    mov     r13d, [rdx]        ; cols
    xor     r14d, r14d         ; 总和
    xor     r15d, r15d         ; 列
.col:
    cmp     r15d, r13d
    jge     .done
    xor     ebp, ebp           ; 本列 1 的个数
    xor     ecx, ecx           ; 行
.row:
    cmp     ecx, r12d
    jge     .cntdone
    movsxd  rax, ecx
    mov     rsi, [rbx + rax*8]
    movsxd  rax, r15d
    mov     eax, [rsi + rax*4]
    ; 若该行第一列为 0，则整行翻转
    mov     r8d, [rsi]
    test    r8d, r8d
    jnz     .nov
    xor     eax, 1
.nov:
    add     ebp, eax
    inc     ecx
    jmp     .row
.cntdone:
    mov     eax, r12d
    sub     eax, ebp
    cmp     ebp, eax
    jge     .use
    mov     ebp, eax
.use:
    ; 位数 = cols-1-j
    mov     ecx, r13d
    dec     ecx
    sub     ecx, r15d
    mov     eax, 1
    shl     eax, cl
    imul    eax, ebp
    add     r14d, eax
    inc     r15d
    jmp     .col
.done:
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