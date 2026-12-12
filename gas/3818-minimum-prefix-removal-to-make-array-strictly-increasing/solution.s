# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3818. Minimum Prefix Removal to Make Array Strictly Increasing
    # int minimumPrefixLength(int *nums, int numsSize)
    # 从右往左找最长的「严格递增后缀」，其起点就是需要删掉的前缀长度。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl minimumPrefixLength
minimumPrefixLength:
    movl %esi, %ecx  # n
    decl %ecx  # 后缀起点
.LminimumPrefixLengthloop:
    testl %ecx, %ecx
    jle .LminimumPrefixLengthfin
    movslq %ecx, %rax
    movslq (%rdi,%rax,4), %r8  # nums[i]
    movslq -4(%rdi,%rax,4), %r9  # nums[i-1]
    cmpq %r8, %r9
    jge .LminimumPrefixLengthfin
    decl %ecx
    jmp .LminimumPrefixLengthloop
.LminimumPrefixLengthfin:
    movl %ecx, %eax
    ret
    .section .note.GNU-stack,"",@progbits

