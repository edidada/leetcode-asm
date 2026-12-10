# LeetCode 2078. Two Furthest Houses With Different Colors
# int maxDistance(int *colors, int colorsSize)
# 最远距离一定涉及端点：分别以最后一个颜色和第一个颜色为基准，
# 从两端向中间扫描，取与基准颜色不同的最远距离。
#
# System V AMD64 ABI: rdi = colors, esi = colorsSize, 返回值 eax

    .text
    .globl  maxDistance
    .type   maxDistance, @function
maxDistance:
    movl    %esi, %eax
    decl    %eax                    # n - 1
    movl    -4(%rdi,%rsi,4), %r8d  # 最后一个房子的颜色
    xorl    %r9d, %r9d              # 最大距离
    xorl    %ecx, %ecx

.Lmd_l1:
    cmpl    %esi, %ecx
    jge     .Lmd_second
    movl    (%rdi,%rcx,4), %edx
    cmpl    %r8d, %edx
    je      .Lmd_n1
    movl    %eax, %r10d
    subl    %ecx, %r10d             # 到最后一个房子的距离
    cmpl    %r9d, %r10d
    jle     .Lmd_n1
    movl    %r10d, %r9d
.Lmd_n1:
    incl    %ecx
    jmp     .Lmd_l1

.Lmd_second:
    movl    (%rdi), %r8d            # 第一个房子的颜色
    movl    %eax, %ecx              # j = n - 1
.Lmd_l2:
    testl   %ecx, %ecx
    js      .Lmd_done
    movl    (%rdi,%rcx,4), %edx
    cmpl    %r8d, %edx
    je      .Lmd_n2
    cmpl    %r9d, %ecx
    jle     .Lmd_n2
    movl    %ecx, %r9d              # 到第一个房子的距离
.Lmd_n2:
    decl    %ecx
    jmp     .Lmd_l2

.Lmd_done:
    movl    %r9d, %eax
    ret
    .size   maxDistance, .-maxDistance

    .section .note.GNU-stack,"",@progbits