; LeetCode 2088. Count Fertile Pyramids in a Land
; int countPyramids(int **grid, int gridSize, int *gridColSize)
; DP：f[i][j] 表示以 (i,j) 为顶点的金字塔高度（覆盖的行数）。
; 正金字塔自底向上、倒金字塔自上而下各做一遍，答案累加 f[i][j]-1。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .bss
pyramid_dp:
    resd 100005

section .text
global countPyramids
countPyramids:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; grid
    mov     r13d, esi               ; m
    mov     r15d, dword [rdx]       ; n（矩形网格）
    lea     r14, [rel pyramid_dp]
    xor     ebx, ebx                ; answer

    ; ---------- 正金字塔：i 从 m-1 递减到 0 ----------
    mov     r10d, r13d
    dec     r10d
.up_row:
    test    r10d, r10d
    js      .up_done
    mov     r8, qword [r12 + r10*8] ; grid[i]
    mov     eax, r10d
    imul    eax, r15d
    shl     eax, 2
    lea     rbp, [r14 + rax]        ; dp[i]
    lea     rdi, [rbp + r15*4]      ; dp[i+1]
    xor     ecx, ecx                ; j
.up_col:
    cmp     ecx, r15d
    jge     .up_next_row
    mov     eax, dword [r8 + rcx*4]
    test    eax, eax
    jz      .up_zero
    mov     eax, 1                  ; 高度至少为 1
    lea     edx, [r10 + 1]
    cmp     edx, r13d
    jge     .up_store               ; 最后一行不能再扩展
    test    ecx, ecx
    jz      .up_store               ; 左边界
    lea     edx, [rcx + 1]
    cmp     edx, r15d
    jge     .up_store               ; 右边界
    ; 高度 = 1 + min(dp[i+1][j-1], dp[i+1][j], dp[i+1][j+1])
    mov     esi, dword [rdi + rcx*4 - 4]
    mov     edx, dword [rdi + rcx*4]
    cmp     edx, esi
    cmovl   esi, edx
    mov     edx, dword [rdi + rcx*4 + 4]
    cmp     edx, esi
    cmovl   esi, edx
    inc     esi
    mov     eax, esi
.up_store:
    mov     dword [rbp + rcx*4], eax
    dec     eax
    jle     .up_skip_add
    add     ebx, eax
.up_skip_add:
    inc     ecx
    jmp     .up_col
.up_zero:
    mov     dword [rbp + rcx*4], 0
    inc     ecx
    jmp     .up_col
.up_next_row:
    dec     r10d
    jmp     .up_row
.up_done:

    ; ---------- 倒金字塔：i 从 0 递增到 m-1 ----------
    xor     r10d, r10d
.down_row:
    cmp     r10d, r13d
    jge     .down_done
    mov     r8, qword [r12 + r10*8]
    mov     eax, r10d
    imul    eax, r15d
    shl     eax, 2
    lea     rbp, [r14 + rax]        ; dp[i]
    mov     rdi, rbp
    mov     eax, r15d
    shl     eax, 2
    sub     rdi, rax                ; dp[i-1]
    xor     ecx, ecx
.down_col:
    cmp     ecx, r15d
    jge     .down_next_row
    mov     eax, dword [r8 + rcx*4]
    test    eax, eax
    jz      .down_zero
    mov     eax, 1
    test    r10d, r10d
    jz      .down_store             ; 第一行不能再扩展
    test    ecx, ecx
    jz      .down_store
    lea     edx, [rcx + 1]
    cmp     edx, r15d
    jge     .down_store
    ; 高度 = 1 + min(dp[i-1][j-1], dp[i-1][j], dp[i-1][j+1])
    mov     esi, dword [rdi + rcx*4 - 4]
    mov     edx, dword [rdi + rcx*4]
    cmp     edx, esi
    cmovl   esi, edx
    mov     edx, dword [rdi + rcx*4 + 4]
    cmp     edx, esi
    cmovl   esi, edx
    inc     esi
    mov     eax, esi
.down_store:
    mov     dword [rbp + rcx*4], eax
    dec     eax
    jle     .down_skip_add
    add     ebx, eax
.down_skip_add:
    inc     ecx
    jmp     .down_col
.down_zero:
    mov     dword [rbp + rcx*4], 0
    inc     ecx
    jmp     .down_col
.down_next_row:
    inc     r10d
    jmp     .down_row
.down_done:

    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
