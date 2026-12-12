# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2834. Find the Minimum Possible Sum of a Beautiful Array
    # int minimumPossibleSum(int n, int target)
    .text
    .globl minimumPossibleSum
minimumPossibleSum:
    movl %esi, %r10d  # target
    movl %r10d, %eax
    sarl $1, %eax  # half = target/2
    cmpl %eax, %edi
    jg .LminimumPossibleSumbig
    movl %edi, %eax
    movl %eax, %ecx
    incl %ecx
    imull %ecx, %eax
    sarl $1, %eax
    jmp .LminimumPossibleSummod
.LminimumPossibleSumbig:
    movl %eax, %r8d  # half
    movl %r8d, %ecx
    incl %ecx
    movl %r8d, %eax
    imull %ecx, %eax
    sarl $1, %eax  # base
    movl %edi, %ecx
    subl %r8d, %ecx  # m
    leal (%r10d,%r10d,1), %r9d
    addl %ecx, %r9d
    decl %r9d
    imull %r9d, %ecx
    sarl $1, %ecx
    addl %ecx, %eax
.LminimumPossibleSummod:
    movl $1000000007, %ecx
    xorl %edx, %edx
    movslq %eax, %rax
    divq %rcx
    movl %edx, %eax
    ret
    .section .note.GNU-stack,"",@progbits

