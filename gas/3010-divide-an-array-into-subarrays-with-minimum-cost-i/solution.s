# LeetCode 3010. Divide an Array Into Subarrays With Minimum Cost I
# int minimumCost(int *nums, int numsSize)
# 成本固定包含 nums[0]，再在 nums[1..] 中取最小的两个元素。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minimumCost
    .type   minimumCost, @function
minimumCost:
    movl    (%rdi), %eax            # nums[0]
    movl    $0x7fffffff, %r8d       # 最小值
    movl    $0x7fffffff, %r9d       # 次小值
    movl    $1, %ecx
.Lmct_loop:
    cmpl    %esi, %ecx
    jge     .Lmct_done
    movl    (%rdi,%rcx,4), %edx
    cmpl    %r8d, %edx
    jge     .Lmct_not_min1
    movl    %r8d, %r9d
    movl    %edx, %r8d
    jmp     .Lmct_next
.Lmct_not_min1:
    cmpl    %r9d, %edx
    jge     .Lmct_next
    movl    %edx, %r9d
.Lmct_next:
    incl    %ecx
    jmp     .Lmct_loop
.Lmct_done:
    addl    %r8d, %eax
    addl    %r9d, %eax
    ret
    .size   minimumCost, .-minimumCost

    .section .note.GNU-stack,"",@progbits