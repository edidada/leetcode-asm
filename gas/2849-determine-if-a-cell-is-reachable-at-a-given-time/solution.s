# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2849. Determine if a Cell Is Reachable at a Given Time
    # bool isReachableAtTime(int sx, int sy, int fx, int fy, int t)
    #
    # 最少步数是切比雪夫距离；起点终点相同时需要特判 t == 1。
    .text
    .globl isReachableAtTime
isReachableAtTime:
    movl %edi, %eax
    subl %edx, %eax
    movl %eax, %r9d
    testl %r9d, %r9d
    jge .LisReachableAtTimea1
    negl %r9d
.LisReachableAtTimea1:
    movl %esi, %eax
    subl %ecx, %eax
    movl %eax, %r10d
    testl %r10d, %r10d
    jge .LisReachableAtTimea2
    negl %r10d
.LisReachableAtTimea2:
    cmpl %r10d, %r9d
    jge .LisReachableAtTimem
    movl %r10d, %r9d
.LisReachableAtTimem:
    # r9d = 最少步数
    cmpl $0, %r9d
    jne .LisReachableAtTimenz
    cmpl $1, %r8d
    je .LisReachableAtTimeno
    movl $1, %eax
    ret
.LisReachableAtTimenz:
    cmpl %r8d, %r9d
    jg .LisReachableAtTimeno
    movl $1, %eax
    ret
.LisReachableAtTimeno:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

