; LeetCode 2373. Largest Local Values in a Matrix
; int **largestLocal(int **grid, int gridSize, int *gridColSize,
;                    int *returnSize, int **returnColumnSizes)
; 对每个 3x3 连续子矩阵暴力求最大值，输出 (n-2)x(n-2) 矩阵。
;
; System V AMD64 ABI: rdi = grid, esi = n, rdx = colSize, rcx = returnSize,
;                     r8 = returnColumnSizes

default rel
%define NMAX 100

section .bss
align 8
ll_rows: resq NMAX
align 4
ll_vals: resd NMAX*NMAX
ll_cols: resd NMAX

section .text
global largestLocal
largestLocal:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; grid
    mov     r13d, esi               ; n
    mov     r14, rcx                ; returnSize
    mov     r15, r8                 ; returnColumnSizes
    mov     r10d, r13d
    sub     r10d, 2                 ; m = n - 2
    mov     [r14], r10d

    lea     rdi, [rel ll_cols]
    xor     ecx, ecx
.cset:
    cmp     ecx, r10d
    jge     .cend
    mov     [rdi + rcx*4], r10d
    inc     ecx
    jmp     .cset
.cend:
    lea     r8, [rel ll_rows]
    lea     r9, [rel ll_vals]
    xor     ebx, ebx                ; i
.i:
    cmp     ebx, r10d
    jge     .done
    mov     eax, ebx
    imul    eax, r10d
    movsxd  rax, eax
    lea     rdx, [r9 + rax*4]       ; 输出第 i 行
    movsxd  rax, ebx
    mov     [r8 + rax*8], rdx
    xor     ebp, ebp                ; j
.j:
    cmp     ebp, r10d
    jge     .inext
    xor     r11d, r11d              ; 当前 3x3 最大值
    xor     ecx, ecx                ; di
.di:
    cmp     ecx, 3
    jge     .jend
    mov     eax, ebx
    add     eax, ecx
    movsxd  rax, eax
    mov     rdi, [r12 + rax*8]      ; 输入第 i+di 行
    xor     esi, esi                ; dj
.dj:
    cmp     esi, 3
    jge     .dinext
    mov     eax, ebp
    add     eax, esi
    movsxd  rax, eax
    mov     eax, [rdi + rax*4]
    cmp     eax, r11d
    jle     .djnext
    mov     r11d, eax
.djnext:
    inc     esi
    jmp     .dj
.dinext:
    inc     ecx
    jmp     .di
.jend:
    mov     eax, ebp                ; 行基址已含 i*m，这里只需列偏移
    mov     [rdx + rax*4], r11d
    inc     ebp
    jmp     .j
.inext:
    inc     ebx
    jmp     .i
.done:
    lea     rax, [rel ll_cols]
    mov     [r15], rax
    lea     rax, [rel ll_rows]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits