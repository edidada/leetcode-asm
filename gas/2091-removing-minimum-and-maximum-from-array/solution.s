# LeetCode 2091. Removing Minimum and Maximum From Array
# int minimumDeletions(int *nums, int numsSize)
# 先找到最小值与最大值的下标，再比较三种删除方式：
# 只从左删、只从右删、两边各删一部分。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  minimumDeletions
    .type   minimumDeletions, @function
minimumDeletions:
    movl    (%rdi), %eax            # min value
    xorl    %edx, %edx              # min index
    movl    (%rdi), %ecx            # max value
    xorl    %r8d, %r8d              # max index
    movl    $1, %r9d                # i
.Lmd_loop:
    cmpl    %esi, %r9d
    jge     .Lmd_ready
    movl    (%rdi,%r9,4), %r10d
    cmpl    %eax, %r10d
    jge     .Lmd_not_min
    movl    %r10d, %eax
    movl    %r9d, %edx
.Lmd_not_min:
    cmpl    %ecx, %r10d
    jle     .Lmd_not_max
    movl    %r10d, %ecx
    movl    %r9d, %r8d
.Lmd_not_max:
    incl    %r9d
    jmp     .Lmd_loop

.Lmd_ready:
    # lo = min(idx_min, idx_max)，hi = max(...)
    movl    %edx, %r9d
    cmpl    %r8d, %r9d
    cmovg   %r8d, %r9d
    movl    %edx, %r10d
    cmpl    %r8d, %r10d
    cmovl   %r8d, %r10d

    leal    1(%r10), %r11d          # 只从左边删
    movl    %esi, %eax
    subl    %r9d, %eax              # 只从右边删
    cmpl    %eax, %r11d
    cmovg   %eax, %r11d
    leal    1(%r9), %eax            # 两边各删一部分
    addl    %esi, %eax
    subl    %r10d, %eax
    cmpl    %eax, %r11d
    cmovg   %eax, %r11d

    movl    %r11d, %eax
    ret
    .size   minimumDeletions, .-minimumDeletions

    .section .note.GNU-stack,"",@progbits