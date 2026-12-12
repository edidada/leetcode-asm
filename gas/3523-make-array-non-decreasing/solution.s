# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3523. Make Array Non-decreasing
    # int maxLength(int *nums, int numsSize)
    # 贪心分块：维护当前块最大值，元素不小于它时另起一块，否则并入当前块，块数即答案。
    #
    # System V AMD64 ABI
    .text
    .globl maxLength
maxLength:
    testl %esi, %esi
    jle .LmaxLengthzero
    movl (%rdi), %eax
    movl $1, %ecx
    movl $1, %edx
.LmaxLengthloop:
    cmpl %esi, %edx
    jge .LmaxLengthdone
    movl (%rdi,%rdx,4), %r8d
    cmpl %eax, %r8d
    jl .LmaxLengthnext
    movl %r8d, %eax
    incl %ecx
.LmaxLengthnext:
    incl %edx
    jmp .LmaxLengthloop
.LmaxLengthdone:
    movl %ecx, %eax
    ret
.LmaxLengthzero:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

