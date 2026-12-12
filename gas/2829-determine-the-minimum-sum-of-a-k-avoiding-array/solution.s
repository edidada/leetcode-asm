# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2829. Determine the Minimum Sum of a k-avoiding Array
    # int minimumSum(int n, int k)
    .text
    .globl minimumSum
minimumSum:
    movl %esi, %r10d  # k
    movl %r10d, %eax
    sarl $1, %eax  # half
    cmpl %eax, %edi
    jg .LminimumSumbig
    movl %edi, %eax
    movl %eax, %ecx
    incl %ecx
    imull %ecx, %eax
    sarl $1, %eax
    ret
.LminimumSumbig:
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
    ret
    .section .note.GNU-stack,"",@progbits

