# LeetCode 2340. Minimum Adjacent Swaps to Make a Valid Array
# int minimumSwaps(int *nums, int numsSize)
# 有效数组要求最小值在最左、最大值在最右。
# 记录最左的最小值下标 i 和最右的最大值下标 j：
#   i < j  -> 需要 i + (n - 1 - j) 次交换
#   i > j  -> 两者交换路径重叠一次，再减 1
#   i == j -> 数组已经有效（单元素或全部相等）
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minimumSwaps
    .type   minimumSwaps, @function
minimumSwaps:
    movl    (%rdi), %eax            # current minimum
    movl    (%rdi), %ecx            # current maximum
    xorl    %edx, %edx              # index of leftmost minimum
    xorl    %r8d, %r8d              # index of rightmost maximum
    xorl    %r9d, %r9d              # scan index
.Lms_loop:
    cmpl    %esi, %r9d
    jge     .Lms_done
    movl    (%rdi,%r9,4), %r10d
    cmpl    %eax, %r10d
    jge     .Lms_check_max
    movl    %r10d, %eax
    movl    %r9d, %edx
.Lms_check_max:
    cmpl    %ecx, %r10d
    jl      .Lms_next
    movl    %r10d, %ecx
    movl    %r9d, %r8d
.Lms_next:
    incl    %r9d
    jmp     .Lms_loop
.Lms_done:
    cmpl    %r8d, %edx
    je      .Lms_already
    leal    -1(%rsi), %eax
    subl    %r8d, %eax              # n - 1 - j
    addl    %edx, %eax              # + i
    cmpl    %r8d, %edx
    jle     .Lms_ret
    decl    %eax                    # overlapping swap
.Lms_ret:
    ret
.Lms_already:
    xorl    %eax, %eax
    ret
    .size   minimumSwaps, .-minimumSwaps

    .section .note.GNU-stack,"",@progbits