# LeetCode 1275. Find Winner on a Tic Tac Toe Game
# char *tictactoe(int **moves, int movesSize, int *movesColSize)
# 用 3x3 棋盘模拟落子：偶数步为 A，奇数步为 B。
# 最后检查 3 行、3 列、2 条对角线；无人获胜时根据步数判断平局或未结束。
#
# System V AMD64 ABI: rdi = moves, esi = movesSize, rdx = movesColSize

    .text
    .globl  tictactoe
    .type   tictactoe, @function
tictactoe:
    leaq    ttt_board(%rip), %r8

    xorl    %ecx, %ecx
    xorl    %eax, %eax
.Ltt_clear:
    cmpl    $9, %ecx
    jge     .Ltt_fill_start
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Ltt_clear

.Ltt_fill_start:
    xorl    %ecx, %ecx
.Ltt_fill:
    cmpl    %esi, %ecx
    jge     .Ltt_check_rows
    movq    (%rdi,%rcx,8), %rax         # moves[i]
    movl    (%rax), %edx                # row
    movl    4(%rax), %r9d               # col
    leal    (%rdx,%rdx,2), %edx         # row * 3
    addl    %r9d, %edx
    movl    %ecx, %eax
    andl    $1, %eax
    incl    %eax                        # A=1, B=2
    movl    %eax, (%r8,%rdx,4)
    incl    %ecx
    jmp     .Ltt_fill

.Ltt_check_rows:
    xorl    %ecx, %ecx
.Ltt_row_loop:
    cmpl    $3, %ecx
    jge     .Ltt_check_cols
    leal    (%rcx,%rcx,2), %edx
    movl    (%r8,%rdx,4), %eax
    testl   %eax, %eax
    jz      .Ltt_next_row
    cmpl    4(%r8,%rdx,4), %eax
    jne     .Ltt_next_row
    cmpl    8(%r8,%rdx,4), %eax
    jne     .Ltt_next_row
    jmp     .Ltt_winner
.Ltt_next_row:
    incl    %ecx
    jmp     .Ltt_row_loop

.Ltt_check_cols:
    xorl    %ecx, %ecx
.Ltt_col_loop:
    cmpl    $3, %ecx
    jge     .Ltt_check_diag
    movl    (%r8,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Ltt_next_col
    cmpl    12(%r8,%rcx,4), %eax
    jne     .Ltt_next_col
    cmpl    24(%r8,%rcx,4), %eax
    jne     .Ltt_next_col
    jmp     .Ltt_winner
.Ltt_next_col:
    incl    %ecx
    jmp     .Ltt_col_loop

.Ltt_check_diag:
    movl    (%r8), %eax
    testl   %eax, %eax
    jz      .Ltt_check_anti
    cmpl    16(%r8), %eax
    jne     .Ltt_check_anti
    cmpl    32(%r8), %eax
    jne     .Ltt_check_anti
    jmp     .Ltt_winner

.Ltt_check_anti:
    movl    8(%r8), %eax
    testl   %eax, %eax
    jz      .Ltt_no_winner
    cmpl    16(%r8), %eax
    jne     .Ltt_no_winner
    cmpl    24(%r8), %eax
    jne     .Ltt_no_winner
    jmp     .Ltt_winner

.Ltt_winner:
    cmpl    $1, %eax
    jne     .Ltt_winner_b
    leaq    ttt_a(%rip), %rax
    ret
.Ltt_winner_b:
    leaq    ttt_b(%rip), %rax
    ret

.Ltt_no_winner:
    cmpl    $9, %esi
    je      .Ltt_draw
    leaq    ttt_pending(%rip), %rax
    ret
.Ltt_draw:
    leaq    ttt_draw(%rip), %rax
    ret
    .size   tictactoe, .-tictactoe

    .bss
    .align  4
ttt_board:
    .zero   36

    .section .rodata
ttt_a:
    .asciz  "A"
ttt_b:
    .asciz  "B"
ttt_draw:
    .asciz  "Draw"
ttt_pending:
    .asciz  "Pending"

    .section .note.GNU-stack,"",@progbits