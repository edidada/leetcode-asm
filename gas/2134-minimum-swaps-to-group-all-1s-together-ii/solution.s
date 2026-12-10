# LeetCode 2134. Minimum Swaps to Group All 1's Together II
# int minSwaps(int *nums, int numsSize)
# 统计 1 的总数 k，在环形数组上用长度为 k 的滑动窗口找最少的 0。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  minSwaps
    .type   minSwaps, @function
minSwaps:
    xorl    %ecx, %ecx              # i
    xorl    %r8d, %r8d              # 1 的总数

.Lms_count:
    cmpl    %esi, %ecx
    jge     .Lms_count_done
    addl    (%rdi,%rcx,4), %r8d
    incl    %ecx
    jmp     .Lms_count

.Lms_count_done:
    testl   %r8d, %r8d
    jz      .Lms_zero

    # 初始窗口 [0, k)
    xorl    %ecx, %ecx
    xorl    %r9d, %r9d              # 窗口内 0 的个数
.Lms_init:
    cmpl    %r8d, %ecx
    jge     .Lms_init_done
    movl    (%rdi,%rcx,4), %eax
    xorl    $1, %eax                # 1 变 0，0 变 1
    addl    %eax, %r9d
    incl    %ecx
    jmp     .Lms_init

.Lms_init_done:
    movl    %r9d, %r10d             # best
    xorl    %ecx, %ecx              # 窗口起点 s

.Lms_slide:
    incl    %ecx
    cmpl    %esi, %ecx
    jge     .Lms_done

    # 移出 nums[s - 1]
    leal    -1(%rcx), %edx
    movl    (%rdi,%rdx,4), %eax
    xorl    $1, %eax
    subl    %eax, %r9d

    # 加入 nums[(s + k - 1) % n]
    leal    -1(%rcx,%r8), %edx
    cmpl    %esi, %edx
    jl      .Lms_no_mod
    subl    %esi, %edx
.Lms_no_mod:
    movl    (%rdi,%rdx,4), %eax
    xorl    $1, %eax
    addl    %eax, %r9d

    cmpl    %r10d, %r9d
    cmovl   %r9d, %r10d
    jmp     .Lms_slide

.Lms_done:
    movl    %r10d, %eax
    ret

.Lms_zero:
    xorl    %eax, %eax
    ret
    .size   minSwaps, .-minSwaps

    .section .note.GNU-stack,"",@progbits