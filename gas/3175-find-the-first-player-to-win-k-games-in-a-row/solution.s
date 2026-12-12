# LeetCode 3175. Find the First Player to Win K Games in a Row
# int findWinningPlayer(int *skills, int skillsSize, int k)
# 从队首开始依次比较：胜者留在队首并累加连胜数，败者移到队尾。
# 一旦连胜数达到 k 就返回该选手；若比完所有对手仍未达到 k，
# 则技能值最大的选手（此时位于队首）必然一直获胜。
#
# System V AMD64 ABI: rdi = skills, esi = skillsSize, edx = k, 返回值 eax

    .text
    .globl  findWinningPlayer
    .type   findWinningPlayer, @function
findWinningPlayer:
    xorl    %eax, %eax              # 当前连胜选手下标
    xorl    %r8d, %r8d              # 连胜数
    movl    $1, %ecx                # 挑战者下标
.Lfw_lp:
    cmpl    %esi, %ecx
    jge     .Lfw_done
    movslq  %eax, %r9
    movslq  %ecx, %r10
    movl    (%rdi,%r9,4), %r11d
    cmpl    (%rdi,%r10,4), %r11d
    jle     .Lfw_lose
    incl    %r8d
    jmp     .Lfw_chk
.Lfw_lose:
    movl    %ecx, %eax
    movl    $1, %r8d
.Lfw_chk:
    cmpl    %edx, %r8d
    jge     .Lfw_done
    incl    %ecx
    jmp     .Lfw_lp
.Lfw_done:
    ret
    .size   findWinningPlayer, .-findWinningPlayer

    .section .note.GNU-stack,"",@progbits