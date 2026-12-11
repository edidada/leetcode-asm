# LeetCode 2240. Number of Ways to Buy Pens and Pencils
# long long waysToBuyPensPencils(int total, int cost1, int cost2)
# 枚举买多少支笔，剩下的钱能买 0..floor(rest / cost2) 支铅笔，
# 方案数为 rest / cost2 + 1，累加即可。
#
# System V AMD64 ABI: edi = total, esi = cost1, edx = cost2

    .text
    .globl  waysToBuyPensPencils
    .type   waysToBuyPensPencils, @function
waysToBuyPensPencils:
    movl    %edx, %r10d             # cost2
    movl    %esi, %r11d             # cost1
    xorl    %r8d, %r8d              # 笔的数量
    xorl    %r9d, %r9d              # 方案总数
.Lwb_loop:
    movl    %r8d, %eax
    imull   %r11d, %eax             # 买笔花费
    cmpl    %edi, %eax
    jg      .Lwb_done
    movl    %edi, %ecx
    subl    %eax, %ecx              # 剩余的钱
    movl    %ecx, %eax
    xorl    %edx, %edx
    divl    %r10d                   # 最多能买多少支铅笔
    addq    %rax, %r9
    incq    %r9                     # 加 1（买 0 支也算一种）
    incl    %r8d
    jmp     .Lwb_loop
.Lwb_done:
    movq    %r9, %rax
    ret
    .size   waysToBuyPensPencils, .-waysToBuyPensPencils

    .section .note.GNU-stack,"",@progbits