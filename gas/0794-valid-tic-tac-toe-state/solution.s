# LeetCode 794. Valid Tic-Tac-Toe State
# int validTicTacToe(char **board, int boardSize, int *boardColSize)
#
# 规则：X 先手；X 赢时 X = O+1；O 赢时 X = O；不可能双方同时赢。
#
# System V AMD64 ABI: rdi = board, esi = boardSize, rdx = boardColSize

    .section .rodata
lines:
    .byte   0,1,2, 3,4,5, 6,7,8, 0,3,6, 1,4,7, 2,5,8, 0,4,8, 2,4,6

    .text
    .globl  validTicTacToe
    .type   validTicTacToe, @function
validTicTacToe:
    movq    (%rdi), %r8
    movq    8(%rdi), %r9
    movq    16(%rdi), %r10
    leaq    cl9(%rip), %r11
    movb    (%r8), %al
    movb    %al, (%r11)
    movb    1(%r8), %al
    movb    %al, 1(%r11)
    movb    2(%r8), %al
    movb    %al, 2(%r11)
    movb    (%r9), %al
    movb    %al, 3(%r11)
    movb    1(%r9), %al
    movb    %al, 4(%r11)
    movb    2(%r9), %al
    movb    %al, 5(%r11)
    movb    (%r10), %al
    movb    %al, 6(%r11)
    movb    1(%r10), %al
    movb    %al, 7(%r11)
    movb    2(%r10), %al
    movb    %al, 8(%r11)

    # 统计 X / O
    xorl    %ecx, %ecx
    movl    $0, g_x(%rip)
    movl    $0, g_o(%rip)
.Lvt_cnt:
    cmpl    $9, %ecx
    jge     .Lvt_cnt_done
    movslq  %ecx, %rax
    movb    (%r11,%rax), %al
    cmpb    $88, %al                # 'X'
    jne     .Lvt_c_o
    incl    g_x(%rip)
    jmp     .Lvt_c_n
.Lvt_c_o:
    cmpb    $79, %al                # 'O'
    jne     .Lvt_c_n
    incl    g_o(%rip)
.Lvt_c_n:
    incl    %ecx
    jmp     .Lvt_cnt
.Lvt_cnt_done:
    # 数量约束：X == O 或 X == O+1
    movl    g_x(%rip), %eax
    movl    g_o(%rip), %edx
    cmpl    %edx, %eax
    je      .Lvt_q_ok
    leal    1(%rdx), %ecx
    cmpl    %ecx, %eax
    jne     .Lvt_no
.Lvt_q_ok:
    # 判断胜负
    movl    $0, g_xw(%rip)
    movl    $0, g_ow(%rip)
    leaq    lines(%rip), %rsi
    xorl    %ecx, %ecx
.Lvt_ll:
    cmpl    $8, %ecx
    jge     .Lvt_ll_done
    movslq  %ecx, %rax
    leaq    (%rax,%rax,2), %rax
    movzbl  (%rsi,%rax), %edx
    movzbl  1(%rsi,%rax), %edi
    movzbl  2(%rsi,%rax), %r8d
    movzbl  (%r11,%rdx), %edx
    movzbl  (%r11,%rdi), %edi
    movzbl  (%r11,%r8), %r8d
    cmpl    %edi, %edx
    jne     .Lvt_ln
    cmpl    %r8d, %edx
    jne     .Lvt_ln
    cmpb    $88, %dl                # 'X'
    jne     .Lvt_lno
    movl    $1, g_xw(%rip)
    jmp     .Lvt_ln
.Lvt_lno:
    cmpb    $79, %dl                # 'O'
    jne     .Lvt_ln
    movl    $1, g_ow(%rip)
.Lvt_ln:
    incl    %ecx
    jmp     .Lvt_ll
.Lvt_ll_done:
    movl    g_xw(%rip), %eax
    movl    g_ow(%rip), %edx
    testl   %eax, %eax
    jz      .Lvt_only_o
    testl   %edx, %edx
    jnz     .Lvt_no
    # X 赢 -> X = O+1
    movl    g_x(%rip), %eax
    movl    g_o(%rip), %edx
    leal    1(%rdx), %ecx
    cmpl    %ecx, %eax
    jne     .Lvt_no
    jmp     .Lvt_yes
.Lvt_only_o:
    testl   %edx, %edx
    jz      .Lvt_yes
    # O 赢 -> X = O
    movl    g_x(%rip), %eax
    movl    g_o(%rip), %edx
    cmpl    %edx, %eax
    jne     .Lvt_no
.Lvt_yes:
    movl    $1, %eax
    ret
.Lvt_no:
    xorl    %eax, %eax
    ret
    .size   validTicTacToe, .-validTicTacToe

    .bss
cl9:
    .zero   9
    .align  4
g_x:
    .zero   4
g_o:
    .zero   4
g_xw:
    .zero   4
g_ow:
    .zero   4

    .section .note.GNU-stack,"",@progbits
