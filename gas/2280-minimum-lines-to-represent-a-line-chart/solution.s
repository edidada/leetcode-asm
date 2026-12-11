# LeetCode 2280. Minimum Lines to Represent a Line Chart
# int minimumLines(int **stockPrices, int stockPricesSize,
#                  int *stockPricesColSize)
# 输入已按天数升序排列。相邻两点确定一条斜率。
# 从第三个点开始，用交叉相乘比较相邻斜率是否相同：
#   (p[i-1]-p[i-2]) * (d[i]-d[i-1]) == (p[i]-p[i-1]) * (d[i-1]-d[i-2])
# 每次斜率变化都需要新的一条线。用 64 位乘法避免溢出。
#
# System V AMD64 ABI: rdi = stockPrices, esi = stockPricesSize,
#                     rdx = stockPricesColSize, 返回值 eax

    .text
    .globl  minimumLines
    .type   minimumLines, @function
minimumLines:
    cmpl    $2, %esi
    jl      .Lml_zero
    movl    $1, %eax                # 至少一条线
    movl    $2, %ecx                # i = 2

.Lml_loop:
    cmpl    %esi, %ecx
    jge     .Lml_done

    movq    -8(%rdi,%rcx,8), %r8    # row i-1
    movq    -16(%rdi,%rcx,8), %r9   # row i-2
    movq    (%rdi,%rcx,8), %r10     # row i

    movl    (%r8), %r11d            # d[i-1]
    subl    (%r9), %r11d            # dx1
    movl    4(%r8), %edx            # p[i-1]
    subl    4(%r9), %edx            # dy1

    movl    (%r10), %r9d            # d[i]
    subl    (%r8), %r9d             # dx2
    movl    4(%r10), %r10d          # p[i]
    subl    4(%r8), %r10d           # dy2

    movslq  %edx, %rdx
    movslq  %r9d, %r9
    imulq   %r9, %rdx               # dy1 * dx2
    movslq  %r10d, %r10
    movslq  %r11d, %r11
    imulq   %r11, %r10              # dy2 * dx1
    cmpq    %r10, %rdx
    je      .Lml_same_line
    incl    %eax
.Lml_same_line:
    incl    %ecx
    jmp     .Lml_loop

.Lml_done:
    ret

.Lml_zero:
    xorl    %eax, %eax
    ret
    .size   minimumLines, .-minimumLines

    .section .note.GNU-stack,"",@progbits