; LeetCode 3240. Minimum Number of Flips to Make Binary Grid Palindromic II
; int minFlips(int **grid, int gridSize, int *gridColSize)
; 要求所有行、所有列都回文，并且网格中 1 的总数能被 4 整除。
;   1. 四角对称组的 4 个格子：代价 min(c, 4-c)；
;   2. 若 m,n 都为奇数，正中心单格必须为 0，代价 grid[m/2][n/2]；
;   3. 中间行、中间列上的成对格子：若两格相同则累加 1 的个数，
;      否则计入一个“不匹配对”，每个需要 1 次翻转；
;   4. 若没有不匹配对且已匹配部分 1 的个数模 4 余 2，需要额外翻 2 个 1。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .text
global minFlips
minFlips:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; grid
    mov     r13d, esi               ; m
    mov     r14d, dword [rdx]       ; n
    xor     r15d, r15d              ; answer
    xor     r10d, r10d              ; 中间行/列已匹配对的 1 个数
    xor     r11d, r11d              ; 不匹配对数

    ; ---- 4 个格子的对称组 ----
    xor     ebx, ebx                ; i
.quad_i:
    mov     eax, r13d
    shr     eax, 1                  ; m / 2
    cmp     ebx, eax
    jge     .quad_done
    xor     ebp, ebp                ; j
.quad_j:
    mov     eax, r14d
    shr     eax, 1                  ; n / 2
    cmp     ebp, eax
    jge     .quad_next
    mov     r8d, r13d
    dec     r8d
    sub     r8d, ebx                ; x = m - 1 - i
    mov     r9d, r14d
    dec     r9d
    sub     r9d, ebp                ; y = n - 1 - j
    mov     rax, [r12 + rbx*8]
    mov     rsi, [r12 + r8*8]
    mov     edi, dword [rax + rbp*4]
    add     edi, dword [rax + r9*4]
    add     edi, dword [rsi + rbp*4]
    add     edi, dword [rsi + r9*4] ; c = 1 的个数
    cmp     edi, 2
    jle     .quad_add
    mov     eax, 4
    sub     eax, edi
    mov     edi, eax
.quad_add:
    add     r15d, edi
    inc     ebp
    jmp     .quad_j
.quad_next:
    inc     ebx
    jmp     .quad_i
.quad_done:

    ; ---- 正中心单格 ----
    test    r13d, 1
    jz      .no_center
    test    r14d, 1
    jz      .no_center
    mov     eax, r13d
    shr     eax, 1
    mov     ecx, r14d
    shr     ecx, 1
    mov     rdx, [r12 + rax*8]
    mov     edx, dword [rdx + rcx*4]
    add     r15d, edx
.no_center:

    ; ---- 中间行（m 为奇数） ----
    test    r13d, 1
    jz      .no_mid_row
    mov     eax, r13d
    shr     eax, 1
    mov     rdi, [r12 + rax*8]      ; 中间行
    xor     ebp, ebp
.mr_j:
    mov     ecx, r14d
    shr     ecx, 1                  ; n / 2
    cmp     ebp, ecx
    jge     .mid_row_done
    mov     edx, r14d
    dec     edx
    sub     edx, ebp                ; n - 1 - j
    mov     eax, dword [rdi + rbp*4]
    mov     r8d, dword [rdi + rdx*4]
    cmp     eax, r8d
    jne     .mr_diff
    add     eax, eax
    add     r10d, eax
    jmp     .mr_next
.mr_diff:
    inc     r11d
.mr_next:
    inc     ebp
    jmp     .mr_j
.mid_row_done:
.no_mid_row:

    ; ---- 中间列（n 为奇数） ----
    test    r14d, 1
    jz      .no_mid_col
    mov     edx, r14d
    shr     edx, 1                  ; 中间列
    xor     ebx, ebx
.mc_i:
    mov     ecx, r13d
    shr     ecx, 1                  ; m / 2
    cmp     ebx, ecx
    jge     .mid_col_done
    mov     r8d, r13d
    dec     r8d
    sub     r8d, ebx                ; x = m - 1 - i
    mov     rdi, [r12 + rbx*8]
    mov     rsi, [r12 + r8*8]
    mov     eax, dword [rdi + rdx*4]
    mov     r8d, dword [rsi + rdx*4]
    cmp     eax, r8d
    jne     .mc_diff
    add     eax, eax
    add     r10d, eax
    jmp     .mc_next
.mc_diff:
    inc     r11d
.mc_next:
    inc     ebx
    jmp     .mc_i
.mid_col_done:
.no_mid_col:

    ; ---- 总数必须能被 4 整除 ----
    mov     eax, r10d
    and     eax, 3
    test    eax, eax
    jz      .add_diff
    test    r11d, r11d
    jz      .add_two
.add_diff:
    add     r15d, r11d
    jmp     .done
.add_two:
    add     r15d, 2

.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
