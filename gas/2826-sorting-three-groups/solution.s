# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2826. Sorting Three Groups
    # int minimumOperations(int* nums, int numsSize)
    #
    # 只含 1/2/3，最少删除数 = n - 最长非降子序列长度。
    .bss
d2826:
    .zero 4 * 4
    .text
    .globl minimumOperations
minimumOperations:
    movl $0, d2826(%rip)
    movl $0, d2826+4(%rip)
    movl $0, d2826+8(%rip)
    movl $0, d2826+12(%rip)
    xorl %ecx, %ecx
.LminimumOperationsl:
    cmpl %esi, %ecx
    jge .LminimumOperationsld
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx  # x
    # best = max(dp[1..x]) + 1
    xorl %r8d, %r8d
    cmpl $1, %edx
    jl .LminimumOperationsskipv
    leaq d2826(%rip), %r9
    movl 4(%r9), %r10d
    cmpl %r8d, %r10d
    jle .LminimumOperationsv2
    movl %r10d, %r8d
.LminimumOperationsv2:
    cmpl $2, %edx
    jl .LminimumOperationsskipv
    movl 8(%r9), %r10d
    cmpl %r8d, %r10d
    jle .LminimumOperationsv3
    movl %r10d, %r8d
.LminimumOperationsv3:
    cmpl $3, %edx
    jl .LminimumOperationsskipv
    movl 12(%r9), %r10d
    cmpl %r8d, %r10d
    jle .LminimumOperationsskipv
    movl %r10d, %r8d
.LminimumOperationsskipv:
    incl %r8d  # 接上自己
    movslq %edx, %rdx
    leaq d2826(%rip), %r9
    cmpl (%r9,%rdx,4), %r8d
    jle .LminimumOperationsnx
    movl %r8d, (%r9,%rdx,4)
.LminimumOperationsnx:
    incl %ecx
    jmp .LminimumOperationsl
.LminimumOperationsld:
    leaq d2826(%rip), %r9
    movl 4(%r9), %eax
    movl 8(%r9), %edx
    cmpl %eax, %edx
    jle .LminimumOperationsm1
    movl %edx, %eax
.LminimumOperationsm1:
    movl 12(%r9), %edx
    cmpl %eax, %edx
    jle .LminimumOperationsm2
    movl %edx, %eax
.LminimumOperationsm2:
    movl %esi, %edx
    subl %eax, %edx
    movl %edx, %eax
    ret
    .section .note.GNU-stack,"",@progbits

