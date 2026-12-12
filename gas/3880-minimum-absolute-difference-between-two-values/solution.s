# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3880. Minimum Absolute Difference Between Two Values
    # int minAbsoluteDifference(int *nums, int numsSize)
    # 记录最近出现的 1 和 2 的下标，每遇到其中一个就与另一个的最近下标求距离并取最小。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl minAbsoluteDifference
minAbsoluteDifference:
    movl $-1, %r8d  # 最近的 1
    movl $-1, %r9d  # 最近的 2
    movl $2147483647, %r10d  # 最小距离
    xorl %ecx, %ecx
.LminAbsoluteDifferenceloop:
    cmpl %esi, %ecx
    jge .LminAbsoluteDifferencedone
    movl (%rdi,%rcx,4), %eax
    cmpl $1, %eax
    je .LminAbsoluteDifferenceone
    cmpl $2, %eax
    je .LminAbsoluteDifferencetwo
    jmp .LminAbsoluteDifferencenext
.LminAbsoluteDifferenceone:
    cmpl $0, %r9d
    jl .LminAbsoluteDifferencekeep1
    movl %ecx, %edx
    subl %r9d, %edx
    cmpl %r10d, %edx
    jge .LminAbsoluteDifferencekeep1
    movl %edx, %r10d
.LminAbsoluteDifferencekeep1:
    movl %ecx, %r8d
    jmp .LminAbsoluteDifferencenext
.LminAbsoluteDifferencetwo:
    cmpl $0, %r8d
    jl .LminAbsoluteDifferencekeep2
    movl %ecx, %edx
    subl %r8d, %edx
    cmpl %r10d, %edx
    jge .LminAbsoluteDifferencekeep2
    movl %edx, %r10d
.LminAbsoluteDifferencekeep2:
    movl %ecx, %r9d
.LminAbsoluteDifferencenext:
    incl %ecx
    jmp .LminAbsoluteDifferenceloop
.LminAbsoluteDifferencedone:
    cmpl $2147483647, %r10d
    jne .LminAbsoluteDifferenceout
    movl $-1, %r10d
.LminAbsoluteDifferenceout:
    movl %r10d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

