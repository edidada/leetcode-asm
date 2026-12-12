# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3959. Check Good Integer
    # bool checkGoodInteger(int n)
    # 逐位累加「平方 - 自身」，最后判断总和是否不小于 50。
    #
    # System V AMD64 ABI: edi = n
    .text
    .globl checkGoodInteger
checkGoodInteger:
    movl %edi, %eax
    xorl %r8d, %r8d  # 差值累加
    movl $10, %r9d
.LcheckGoodIntegerloop:
    xorl %edx, %edx
    divl %r9d
    movl %edx, %ecx
    imull %edx, %ecx
    subl %edx, %ecx
    addl %ecx, %r8d
    testl %eax, %eax
    jnz .LcheckGoodIntegerloop
    xorl %eax, %eax
    cmpl $50, %r8d
    setge %al
    ret
    .section .note.GNU-stack,"",@progbits

