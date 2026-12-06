; LeetCode 1275. Find Winner on a Tic Tac Toe Game
; char *tictactoe(int **moves, int movesSize, int *movesColSize)
; 用 3x3 棋盘模拟落子：偶数步为 A，奇数步为 B。
; 最后检查 3 行、3 列、2 条对角线；无人获胜时根据步数判断平局或未结束。
;
; System V AMD64 ABI: rdi = moves, esi = movesSize, rdx = movesColSize

default rel

section .bss
align 4
ttt_board:
    resd 9

section .rodata
ttt_a:       db "A", 0
ttt_b:       db "B", 0
ttt_draw:    db "Draw", 0
ttt_pending: db "Pending", 0

section .text
global tictactoe
tictactoe:
    lea     r8, [rel ttt_board]

    xor     ecx, ecx
    xor     eax, eax
.clear:
    cmp     ecx, 9
    jge     .fill_start
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .clear

.fill_start:
    xor     ecx, ecx
.fill:
    cmp     ecx, esi
    jge     .check_rows
    mov     rax, qword [rdi + rcx*8]    ; moves[i]
    mov     edx, dword [rax]            ; row
    mov     r9d, dword [rax + 4]        ; col
    lea     edx, [rdx + rdx*2]          ; row * 3
    add     edx, r9d
    mov     eax, ecx
    and     eax, 1
    inc     eax                         ; A=1, B=2
    mov     dword [r8 + rdx*4], eax
    inc     ecx
    jmp     .fill

.check_rows:
    xor     ecx, ecx
.row_loop:
    cmp     ecx, 3
    jge     .check_cols
    lea     edx, [rcx + rcx*2]
    mov     eax, dword [r8 + rdx*4]
    test    eax, eax
    jz      .next_row
    cmp     eax, dword [r8 + rdx*4 + 4]
    jne     .next_row
    cmp     eax, dword [r8 + rdx*4 + 8]
    jne     .next_row
    jmp     .winner
.next_row:
    inc     ecx
    jmp     .row_loop

.check_cols:
    xor     ecx, ecx
.col_loop:
    cmp     ecx, 3
    jge     .check_diag
    mov     eax, dword [r8 + rcx*4]
    test    eax, eax
    jz      .next_col
    cmp     eax, dword [r8 + rcx*4 + 12]
    jne     .next_col
    cmp     eax, dword [r8 + rcx*4 + 24]
    jne     .next_col
    jmp     .winner
.next_col:
    inc     ecx
    jmp     .col_loop

.check_diag:
    mov     eax, dword [r8]
    test    eax, eax
    jz      .check_anti
    cmp     eax, dword [r8 + 16]
    jne     .check_anti
    cmp     eax, dword [r8 + 32]
    jne     .check_anti
    jmp     .winner

.check_anti:
    mov     eax, dword [r8 + 8]
    test    eax, eax
    jz      .no_winner
    cmp     eax, dword [r8 + 16]
    jne     .no_winner
    cmp     eax, dword [r8 + 24]
    jne     .no_winner
    jmp     .winner

.winner:
    cmp     eax, 1
    jne     .winner_b
    lea     rax, [rel ttt_a]
    ret
.winner_b:
    lea     rax, [rel ttt_b]
    ret

.no_winner:
    cmp     esi, 9
    je      .draw
    lea     rax, [rel ttt_pending]
    ret
.draw:
    lea     rax, [rel ttt_draw]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
