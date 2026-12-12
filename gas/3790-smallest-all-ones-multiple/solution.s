# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3790. Smallest All-Ones Multiple
    # int minAllOneMultiple(int k)
    # 从小到大算 1, 11, 111, ... 对 k 的余数，余数为 0 时的位数就是答案；
    # 余数状态最多 k 个，k 步内无解即返回 -1。
    #
    # System V AMD64 ABI: edi = k
    .text
    .globl minAllOneMultiple
minAllOneMultiple:
    movl %edi, %ecx  # k
    movl $1, %eax
    xorl %edx, %edx
    divl %ecx  # 1 % k
    movl %edx, %r8d  # 当前余数
    movl $1, %r9d  # 位数
.LminAllOneMultipleloop:
    cmpl %ecx, %r9d
    jg .LminAllOneMultiplenone
    testl %r8d, %r8d
    jz .LminAllOneMultiplefound
    movl %r8d, %eax
    imull $10, %eax, %eax
    addl $1, %eax
    xorl %edx, %edx
    divl %ecx
    movl %edx, %r8d
    incl %r9d
    jmp .LminAllOneMultipleloop
.LminAllOneMultiplefound:
    movl %r9d, %eax
    ret
.LminAllOneMultiplenone:
    movl $-1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

