# LeetCode 1423. Maximum Points You Can Obtain from Cards
# int maxScore(int *cardPoints, int cardPointsSize, int k)
# 先取前 k 张，再逐次用右边的牌替换左边的牌，过程中记录最大值。
#
# System V AMD64 ABI: rdi = cardPoints, esi = cardPointsSize, edx = k

    .text
    .globl  maxScore
    .type   maxScore, @function
maxScore:
    xorl    %r8d, %r8d              # 当前窗口和
    xorl    %ecx, %ecx
.Lmp_sum_first:
    cmpl    %edx, %ecx
    jge     .Lmp_slide_init
    addl    (%rdi,%rcx,4), %r8d
    incl    %ecx
    jmp     .Lmp_sum_first

.Lmp_slide_init:
    movl    %r8d, %r9d              # best = 前 k 张之和
    movl    $1, %ecx                # i = 1
.Lmp_slide:
    cmpl    %edx, %ecx
    jg      .Lmp_done
    movl    %esi, %eax
    subl    %ecx, %eax              # n - i
    addl    (%rdi,%rax,4), %r8d
    movl    %edx, %eax
    subl    %ecx, %eax              # k - i
    subl    (%rdi,%rax,4), %r8d
    cmpl    %r9d, %r8d
    jle     .Lmp_next
    movl    %r8d, %r9d
.Lmp_next:
    incl    %ecx
    jmp     .Lmp_slide

.Lmp_done:
    movl    %r9d, %eax
    ret
    .size   maxScore, .-maxScore

    .section .note.GNU-stack,"",@progbits