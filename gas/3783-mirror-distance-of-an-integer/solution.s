# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3783. Mirror Distance of an Integer
    # int mirrorDistance(int n)
    # 反转十进制数位后求绝对差。
    #
    # System V AMD64 ABI: edi = n
    .text
    .globl mirrorDistance
mirrorDistance:
    movslq %edi, %r10  # 原始值
    xorl %r8d, %r8d  # 反转值
    movl %edi, %eax
.LmirrorDistancerev:
    testl %eax, %eax
    jz .LmirrorDistancerev_done
    xorl %edx, %edx
    movl $10, %ecx
    divl %ecx
    imull $10, %r8d, %r8d
    addl %edx, %r8d
    jmp .LmirrorDistancerev
.LmirrorDistancerev_done:
    movl %r10d, %eax
    subl %r8d, %eax
    movl %eax, %ecx
    sarl $31, %ecx
    xorl %ecx, %eax
    subl %ecx, %eax  # abs(n - reverse)
    ret
    .section .note.GNU-stack,"",@progbits

