# LeetCode 2848. Points That Intersect With Cars
# int numberOfPoints(int **nums, int numsSize, int *numsColSize)
# 坐标范围只有 1..100，用布尔数组标记被任意区间覆盖的点，最后统计。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = numsColSize

    .text
    .globl  numberOfPoints
    .type   numberOfPoints, @function
numberOfPoints:
    leaq    covered_points(%rip), %r8

    # 清空 0..100
    xorl    %eax, %eax
.Lnp_zero:
    cmpl    $101, %eax
    jge     .Lnp_rows
    movb    $0, (%r8,%rax)
    incl    %eax
    jmp     .Lnp_zero

.Lnp_rows:
    xorl    %r9d, %r9d              # i
.Lnp_row_loop:
    cmpl    %esi, %r9d
    jge     .Lnp_count
    movq    (%rdi,%r9,8), %r10      # nums[i]
    movl    (%r10), %ecx            # start
    movl    4(%r10), %edx           # end
.Lnp_fill:
    cmpl    %edx, %ecx
    jg      .Lnp_next_row
    movb    $1, (%r8,%rcx)
    incl    %ecx
    jmp     .Lnp_fill
.Lnp_next_row:
    incl    %r9d
    jmp     .Lnp_row_loop

.Lnp_count:
    xorl    %eax, %eax              # result
    movl    $1, %ecx
.Lnp_count_loop:
    cmpl    $100, %ecx
    jg      .Lnp_done
    cmpb    $0, (%r8,%rcx)
    je      .Lnp_skip
    incl    %eax
.Lnp_skip:
    incl    %ecx
    jmp     .Lnp_count_loop

.Lnp_done:
    ret
    .size   numberOfPoints, .-numberOfPoints

    .bss
    .align  1
covered_points:
    .zero   101

    .section .note.GNU-stack,"",@progbits