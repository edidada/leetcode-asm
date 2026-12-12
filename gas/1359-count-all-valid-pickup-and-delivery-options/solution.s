# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1359. Count All Valid Pickup and Delivery Options
    # int countOrders(int n)
    #
    # 答案 = prod_{i=1..n} i*(2i-1) mod 1e9+7
    .text
    .globl countOrders
countOrders:
    movl $1000000007, %r8d
    movl $1, %eax
    movl $1, %ecx
.LcountOrdersl:
    cmpl %edi, %ecx
    jg .LcountOrdersd
    movl %ecx, %r9d
    addl %r9d, %r9d
    decl %r9d  # 2i-1
    imulq %r9, %rax
    xorl %edx, %edx
    divq %r8  # 取余
    movq %rdx, %rax
    movl %ecx, %r9d
    imulq %r9, %rax
    xorl %edx, %edx
    divq %r8
    movq %rdx, %rax
    incl %ecx
    jmp .LcountOrdersl
.LcountOrdersd:
    ret
    .section .note.GNU-stack,"",@progbits

