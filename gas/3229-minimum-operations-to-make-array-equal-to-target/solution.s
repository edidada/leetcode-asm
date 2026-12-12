# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3229. Minimum Operations to Make Array Equal to Target
    # long long minimumOperations(int *nums, int numsSize, int *target, int targetSize)
    # 令 diff[i] = nums[i] - target[i]。一次区间加减只能改变一段连续区间，
    # 最少操作次数等于 diff 数组（首尾补 0）所有正上升之和：
    #   sum(max(0, diff[i] - diff[i-1]))，其中 diff[-1] = diff[n] = 0。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = target, rcx = targetSize
    .text
    .globl minimumOperations
minimumOperations:
    xorl %eax, %eax  # result = 0
    xorl %r8d, %r8d  # prev = 0
    xorl %ecx, %ecx  # i = 0
.LminimumOperationsloop:
    cmpl %esi, %ecx
    jge .LminimumOperationstail
    movl (%rdi,%rcx,4), %r9d
    subl (%rdx,%rcx,4), %r9d
    movslq %r9d, %r9  # cur = nums[i] - target[i]
    movq %r9, %r10
    subq %r8, %r10  # rise = cur - prev
    jle .LminimumOperationsno_rise
    addq %r10, %rax
.LminimumOperationsno_rise:
    movq %r9, %r8
    incl %ecx
    jmp .LminimumOperationsloop
.LminimumOperationstail:
    testq %r8, %r8
    jge .LminimumOperationsdone
    negq %r8  # 回落到 0 的正上升
    addq %r8, %rax
.LminimumOperationsdone:
    ret
    .section .note.GNU-stack,"",@progbits

