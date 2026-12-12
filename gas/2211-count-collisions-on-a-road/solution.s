# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2211. Count Collisions on a Road
    # int countCollisions(char* directions)
    #
    # 会参与碰撞的只有「第一个 R 之后、最后一个 L 之前」这一段里的非 S 车辆。
    .text
    .globl countCollisions
countCollisions:
    xorl %eax, %eax  # n
    xorl %r8d, %r8d  # 第一个 R
    movl $-1, %r8d
    xorl %r9d, %r9d  # 最后一个 L
    movl $-1, %r9d
    xorl %ecx, %ecx
.LcountCollisionsscan:
    movzbl (%rdi,%rcx,1), %edx
    testl %edx, %edx
    jz .LcountCollisionsscand
    cmpl $82, %edx
    jne .LcountCollisionsnotr
    cmpl $-1, %r8d
    jne .LcountCollisionsnotr
    movl %ecx, %r8d
.LcountCollisionsnotr:
    cmpl $76, %edx
    jne .LcountCollisionsnext
    movl %ecx, %r9d
.LcountCollisionsnext:
    incl %ecx
    jmp .LcountCollisionsscan
.LcountCollisionsscand:
    cmpl $-1, %r8d
    je .LcountCollisionszero
    cmpl $-1, %r9d
    je .LcountCollisionszero
    cmpl %r9d, %r8d
    jg .LcountCollisionszero
    xorl %eax, %eax  # 结果
    movl %r8d, %ecx
.LcountCollisionscnt:
    cmpl %r9d, %ecx
    jg .LcountCollisionsdone
    movzbl (%rdi,%rcx,1), %edx
    cmpl $83, %edx
    je .LcountCollisionsnx
    incl %eax
.LcountCollisionsnx:
    incl %ecx
    jmp .LcountCollisionscnt
.LcountCollisionsdone:
    ret
.LcountCollisionszero:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

