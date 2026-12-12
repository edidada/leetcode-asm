# LeetCode 3200. Maximum Height of a Triangle
# int maxHeightOfTriangle(int red, int blue)
# 分别模拟「第一行用红色」和「第一行用蓝色」两种情况：
# 第 h 行需要 h 个对应颜色的球，颜色逐行交替，取两种方案的最大高度。
#
# System V AMD64 ABI: edi = red, esi = blue, 返回值 eax

    .text
    .globl  maxHeightOfTriangle
    .type   maxHeightOfTriangle, @function
maxHeightOfTriangle:
    # 情况一：第 1 行用红色
    movl    %edi, %r8d              # available red
    movl    %esi, %r9d              # available blue
    call    .Lmht_sim
    movl    %eax, %r10d             # best = red-first height

    # 情况二：第 1 行用蓝色
    movl    %esi, %r8d              # available red = blue
    movl    %edi, %r9d              # available blue = red
    call    .Lmht_sim
    cmpl    %r10d, %eax
    jge     .Lmht_ret
    movl    %r10d, %eax

.Lmht_ret:
    ret

# 输入：r8d = 当前颜色的球数, r9d = 另一颜色的球数
# 输出：eax = 可搭建的最大高度
.Lmht_sim:
    xorl    %eax, %eax              # height = 0
    movl    $1, %edx                # balls needed for current row
    movl    $1, %r11d               # 1 = 用第一种颜色, 0 = 第二种
.Lmht_sim_loop:
    testl   %r11d, %r11d
    jz      .Lmht_use_second
    cmpl    %edx, %r8d
    jl      .Lmht_sim_done
    subl    %edx, %r8d
    jmp     .Lmht_row_done
.Lmht_use_second:
    cmpl    %edx, %r9d
    jl      .Lmht_sim_done
    subl    %edx, %r9d
.Lmht_row_done:
    incl    %eax
    incl    %edx
    xorl    $1, %r11d
    jmp     .Lmht_sim_loop
.Lmht_sim_done:
    ret
    .size   maxHeightOfTriangle, .-maxHeightOfTriangle

    .section .note.GNU-stack,"",@progbits