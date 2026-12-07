; LeetCode 3148. Maximum Difference Score in a Grid
; int maxScoreGrid(int **grid, int gridSize, int *gridColSize)
; 路径只能向右或向下跳，得分是终点值减起点值。
; 对每个终点 (r,c)，最优起点是它左上区域（包含同行左侧、同列上方）的最小值。
; 用一维数组 mn[c] 维护“上方所有行在 0..c 列”的最小值，left 维护当前行左侧最小值。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .bss
align 4
mg_mn:
    resd 1005

section .text
global maxScoreGrid
maxScoreGrid:
    push    rbx
    push    r12
    push    r13
    mov     r8d, dword [rdx]        ; n = 列数
    lea     r9, [rel mg_mn]
    xor     ecx, ecx
.init:
    cmp     ecx, r8d
    jge     .rows
    mov     dword [r9 + rcx*4], 0x7fffffff
    inc     ecx
    jmp     .init
.rows:
    xor     r10d, r10d              ; r = 行
    mov     ebx, 0x80000000         ; best = INT_MIN
.row:
    cmp     r10d, esi
    jge     .done
    mov     r11, qword [rdi + r10*8]
    mov     r12d, 0x7fffffff        ; left = 当前行左侧最小值
    xor     ecx, ecx                ; c = 列
.col:
    cmp     ecx, r8d
    jge     .next_row
    mov     eax, dword [r11 + rcx*4]
    mov     r13d, eax               ; 当前格子值
    mov     edx, r10d
    or      edx, ecx
    jz      .after_cand             ; 左上角没有可用的起点
    ; prev = min(mn[c], left)
    mov     edx, dword [r9 + rcx*4]
    cmp     r12d, edx
    jge     .have_prev
    mov     edx, r12d
.have_prev:
    mov     eax, r13d
    sub     eax, edx
    cmp     eax, ebx
    jle     .after_cand
    mov     ebx, eax
.after_cand:
    cmp     r13d, r12d
    jge     .left_ok
    mov     r12d, r13d
.left_ok:
    mov     eax, dword [r9 + rcx*4]
    cmp     r12d, eax
    jge     .mn_ok
    mov     dword [r9 + rcx*4], r12d
.mn_ok:
    inc     ecx
    jmp     .col
.next_row:
    inc     r10d
    jmp     .row
.done:
    mov     eax, ebx
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
