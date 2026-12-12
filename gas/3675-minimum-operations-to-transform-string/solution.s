# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3675. Minimum Operations to Transform String
    # int minOperations(char *s)
    # 某个字符 c 变成 'a' 需要 (26 - (c - 'a')) % 26 次操作；
    # 由于「整体推进」可以复用，答案是出现过的字符里这个值的最大值。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl minOperations
minOperations:
    xorl %eax, %eax  # 当前最大值
.LminOperationsloop:
    movzbl (%rdi), %ecx
    testl %ecx, %ecx
    jz .LminOperationsdone
    subl $97, %ecx  # c - 'a'
    movl $26, %edx
    subl %ecx, %edx
    cmpl $26, %edx
    jne .LminOperationscmp
    xorl %edx, %edx
.LminOperationscmp:
    cmpl %eax, %edx
    jle .LminOperationsnext
    movl %edx, %eax
.LminOperationsnext:
    incq %rdi
    jmp .LminOperationsloop
.LminOperationsdone:
    ret
    .section .note.GNU-stack,"",@progbits

