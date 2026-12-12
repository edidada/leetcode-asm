# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4034. Minimum Bishop Moves to Reach Target
    # int minBishopMoves(int *source, int sourceSize, int *target, int targetSize)
    # 象走斜线，同色才可达：同点 0 步；同一对角线 1 步；同色不同对角线 2 步；异色返回 -1。
    #
    # System V AMD64 ABI: rdi = source, esi = sourceSize, rdx = target, ecx = targetSize
    .text
    .globl minBishopMoves
minBishopMoves:
    movl (%rdi), %r8d  # sr
    movl 4(%rdi), %r9d  # sc
    movl (%rdx), %r10d  # tr
    movl 4(%rdx), %r11d  # tc
    # 颜色奇偶性：(r + c) 的奇偶必须一致
    movl %r8d, %eax
    addl %r9d, %eax
    andl $1, %eax
    movl %r10d, %ecx
    addl %r11d, %ecx
    andl $1, %ecx
    cmpl %ecx, %eax
    jne .LminBishopMovesneg
    # 同点
    cmpl %r10d, %r8d
    jne .LminBishopMovesnotsame
    cmpl %r11d, %r9d
    jne .LminBishopMovesnotsame
    xorl %eax, %eax
    ret
.LminBishopMovesnotsame:
    # 同一对角线：|dr| == |dc|
    movl %r8d, %eax
    subl %r10d, %eax
    movl %eax, %ecx
    negl %ecx
    cmpl $0, %eax
    jge .LminBishopMovesa1
    movl %ecx, %eax
.LminBishopMovesa1:
    movl %r9d, %ecx
    subl %r11d, %ecx
    movl %ecx, %edx
    negl %edx
    cmpl $0, %ecx
    jge .LminBishopMovesa2
    movl %edx, %ecx
.LminBishopMovesa2:
    cmpl %ecx, %eax
    jne .LminBishopMovestwo
    movl $1, %eax
    ret
.LminBishopMovestwo:
    movl $2, %eax
    ret
.LminBishopMovesneg:
    movl $-1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

