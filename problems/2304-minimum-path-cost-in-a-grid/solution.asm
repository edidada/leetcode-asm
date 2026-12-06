; LeetCode 2304. Minimum Path Cost in a Grid
; int minPathCost(int **grid, int gridSize, int *gridColSize,
;                 int **moveCost, int moveCostSize, int *moveCostColSize)
; 逐行动态规划。dp[j] 表示到达当前行第 j 列的最小代价。
; 从上一行第 k 列移动到当前行第 j 列，代价为
;   dp[k] + moveCost[grid[prev][k]][j]
; 对每个 j 取所有 k 中的最小值，再加上当前格子的值。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
;                     rcx = moveCost, r8d = moveCostSize,
;                     r9 = moveCostColSize

default rel

section .bss
align 4
path_dp:
    resd 128
align 4
path_ndp:
    resd 128

section .text
global minPathCost
minPathCost:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                    ; grid
    mov     r13d, esi                   ; gridSize
    mov     r14d, dword [rdx]           ; 列数 n
    mov     r12, rcx                    ; moveCost
    lea     r15, [rel path_dp]
    lea     rbp, [rel path_ndp]

    mov     rax, qword [rbx]            ; 第一行
    xor     ecx, ecx
.init:
    cmp     ecx, r14d
    jge     .rows_init
    mov     edx, dword [rax + rcx*4]
    mov     dword [r15 + rcx*4], edx
    inc     ecx
    jmp     .init

.rows_init:
    mov     r8d, 1

.row_loop:
    cmp     r8d, r13d
    jge     .finish

    mov     r10, qword [rbx + r8*8 - 8] ; 上一行
    mov     r11, qword [rbx + r8*8]     ; 当前行
    xor     r9d, r9d                    ; j

.col_loop:
    cmp     r9d, r14d
    jge     .next_row

    mov     esi, 0x7fffffff             ; best
    xor     ecx, ecx                    ; k
.k_loop:
    cmp     ecx, r14d
    jge     .set_cell
    mov     eax, dword [r10 + rcx*4]    ; 上一行第 k 列的值
    mov     rdx, qword [r12 + rax*8]    ; moveCost[value] 行
    mov     edx, dword [rdx + r9*4]     ; 移动到第 j 列的代价
    add     edx, dword [r15 + rcx*4]    ; + dp[k]
    cmp     edx, esi
    jge     .k_next
    mov     esi, edx
.k_next:
    inc     ecx
    jmp     .k_loop

.set_cell:
    mov     eax, dword [r11 + r9*4]     ; 当前格子的值
    add     eax, esi
    mov     dword [rbp + r9*4], eax
    inc     r9d
    jmp     .col_loop

.next_row:
    xchg    r15, rbp
    inc     r8d
    jmp     .row_loop

.finish:
    mov     eax, dword [r15]
    mov     ecx, 1
.min_loop:
    cmp     ecx, r14d
    jge     .done
    mov     edx, dword [r15 + rcx*4]
    cmp     edx, eax
    jge     .min_next
    mov     eax, edx
.min_next:
    inc     ecx
    jmp     .min_loop

.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
