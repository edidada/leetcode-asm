# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4070. Minimum Rotations to Dial a Number I
    # int minRotations(char *s)
    # 圆盘上从 a 转到 b 的最少步数是 min(|a-b|, 10-|a-b|)，顺序累加即可。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl minRotations
minRotations:
    xorl %r8d, %r8d  # 总步数
    xorl %r9d, %r9d  # 当前指针数字
    xorl %ecx, %ecx
.LminRotationsloop:
    movzbl (%rdi,%rcx,1), %eax
    testl %eax, %eax
    jz .LminRotationsdone
    subl $48, %eax
    movl %eax, %edx
    subl %r9d, %edx
    movl %edx, %r10d
    negl %r10d
    cmpl $0, %edx
    jge .LminRotationspos
    movl %r10d, %edx
.LminRotationspos:
    movl $10, %r10d
    subl %edx, %r10d
    cmpl %r10d, %edx
    jle .LminRotationsadd
    movl %r10d, %edx
.LminRotationsadd:
    addl %edx, %r8d
    movl %eax, %r9d
    incl %ecx
    jmp .LminRotationsloop
.LminRotationsdone:
    movl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

