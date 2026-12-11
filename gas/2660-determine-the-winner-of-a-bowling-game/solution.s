# LeetCode 2660. Determine the Winner of a Bowling Game
# int isWinner(int *player1, int player1Size, int *player2, int player2Size)
# 若之前两球中任一球为 10，则当前球得分翻倍。
# 返回 1 表示玩家 1 获胜，2 表示玩家 2 获胜，0 表示平局。
#
# System V AMD64 ABI: rdi = player1, esi = player1Size,
#                     rdx = player2, ecx = player2Size

    .text
    .globl  isWinner
    .type   isWinner, @function
isWinner:
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movq    %rdx, %r12              # player2
    movl    %ecx, %r13d             # player2Size

    call    .Lbowling_score         # rdi/esi 已是玩家 1
    movl    %eax, %r14d             # score1

    movq    %r12, %rdi
    movl    %r13d, %esi
    call    .Lbowling_score         # score2 -> eax

    cmpl    %eax, %r14d
    jg      .Liw_player1
    jl      .Liw_player2
    xorl    %eax, %eax
    jmp     .Liw_out
.Liw_player1:
    movl    $1, %eax
    jmp     .Liw_out
.Liw_player2:
    movl    $2, %eax
.Liw_out:
    popq    %r14
    popq    %r13
    popq    %r12
    ret
    .size   isWinner, .-isWinner

# 输入 rdi = 分数数组, esi = 长度，输出 eax = 总分
.Lbowling_score:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lbs_loop:
    cmpl    %esi, %ecx
    jge     .Lbs_done
    movl    (%rdi,%rcx,4), %edx

    cmpl    $1, %ecx
    jl      .Lbs_add
    cmpl    $10, -4(%rdi,%rcx,4)
    je      .Lbs_double
    cmpl    $2, %ecx
    jl      .Lbs_add
    cmpl    $10, -8(%rdi,%rcx,4)
    jne     .Lbs_add
.Lbs_double:
    addl    %edx, %edx
.Lbs_add:
    addl    %edx, %eax
    incl    %ecx
    jmp     .Lbs_loop
.Lbs_done:
    ret

    .section .note.GNU-stack,"",@progbits