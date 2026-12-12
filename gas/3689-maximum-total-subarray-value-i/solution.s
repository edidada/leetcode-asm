# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3689. Maximum Total Subarray Value I
    # long long maxTotalValue(int *nums, int numsSize, int k)
    # 整个数组的 (max - min) 不小于任何子数组的极差，且同一子数组允许重复选取，
    # 因此答案 = (全局最大 - 全局最小) * k。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .text
    .globl maxTotalValue
maxTotalValue:
    movslq (%rdi), %rax  # max
    movl %eax, %r8d
    movl %eax, %r9d  # min
    xorl %ecx, %ecx
.LmaxTotalValueloop:
    incl %ecx
    cmpl %esi, %ecx
    jge .LmaxTotalValuedone
    movslq (%rdi,%rcx,4), %rax
    cmpq %r8, %rax
    jle .LmaxTotalValueno_max
    movq %rax, %r8
.LmaxTotalValueno_max:
    cmpq %r9, %rax
    jge .LmaxTotalValuenext
    movq %rax, %r9
.LmaxTotalValuenext:
    jmp .LmaxTotalValueloop
.LmaxTotalValuedone:
    movq %r8, %rax
    subq %r9, %rax
    movslq %edx, %rdx
    imulq %rdx, %rax
    ret
    .section .note.GNU-stack,"",@progbits

