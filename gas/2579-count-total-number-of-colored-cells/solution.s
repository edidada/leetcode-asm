# LeetCode 2579. Count Total Number of Colored Cells
# long long coloredCells(int n)
# 第 n 分钟新增 4(n-1) 个格子，累加得到总数 1 + 2n(n-1)。
#
# System V AMD64 ABI: edi = n, 返回值 rax

    .text
    .globl  coloredCells
    .type   coloredCells, @function
coloredCells:
    movslq  %edi, %rax
    movq    %rax, %rcx
    decq    %rcx                    # n - 1
    imulq   %rcx, %rax              # n(n - 1)
    addq    %rax, %rax
    incq    %rax                    # 1 + 2n(n - 1)
    ret
    .size   coloredCells, .-coloredCells

    .section .note.GNU-stack,"",@progbits