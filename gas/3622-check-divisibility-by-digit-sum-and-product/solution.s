# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3622. Check Divisibility by Digit Sum and Product
    # bool checkDivisibility(int n)
    # 求 n 的各位数字之和与各位数字之积，判断 n 能否被二者之和整除。
    #
    # System V AMD64 ABI: edi = n
    .text
    .globl checkDivisibility
checkDivisibility:
    movl %edi, %eax
    movl %edi, %r8d  # original n
    xorl %r9d, %r9d  # digit sum = 0
    movl $1, %r10d  # digit product = 1
.LcheckDivisibilityloop:
    testl %eax, %eax
    jz .LcheckDivisibilitycheck
    xorl %edx, %edx
    movl $10, %ecx
    divl %ecx  # edx = digit
    addl %edx, %r9d
    imull %edx, %r10d
    jmp .LcheckDivisibilityloop
.LcheckDivisibilitycheck:
    movl %r9d, %ecx
    addl %r10d, %ecx  # divisor = sum + product
    testl %ecx, %ecx
    jz .LcheckDivisibilityfalse
    movl %r8d, %eax
    xorl %edx, %edx
    divl %ecx
    testl %edx, %edx
    jz .LcheckDivisibilitytrue
.LcheckDivisibilityfalse:
    xorl %eax, %eax
    ret
.LcheckDivisibilitytrue:
    movl $1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

