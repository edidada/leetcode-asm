# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3833. Count Dominant Indices
    # int dominantIndices(int *nums, int numsSize)
    # 从右往左维护后缀和与后缀个数，i 处支配当且仅当 nums[i] > 后缀平均，
    # 等价于 nums[i] * 后缀个数 > 后缀和（避免浮点）。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl dominantIndices
dominantIndices:
    movl %esi, %ecx  # n
    cmpl $1, %ecx
    jle .LdominantIndiceszero
    movslq %ecx, %rax
    decq %rax
    movslq (%rdi,%rax,4), %r8  # 后缀和
    movl $1, %r9d  # 后缀个数
    xorl %r10d, %r10d  # 答案
    decq %rax
.LdominantIndicesloop:
    testq %rax, %rax
    js .LdominantIndicesdone
    movslq (%rdi,%rax,4), %r11  # nums[i]
    movq %r11, %rdx
    movslq %r9d, %rsi
    imulq %rsi, %rdx  # nums[i] * cnt
    cmpq %r8, %rdx
    jle .LdominantIndicesnext
    incl %r10d
.LdominantIndicesnext:
    addq %r11, %r8
    incl %r9d
    decq %rax
    jmp .LdominantIndicesloop
.LdominantIndicesdone:
    movl %r10d, %eax
    ret
.LdominantIndiceszero:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

