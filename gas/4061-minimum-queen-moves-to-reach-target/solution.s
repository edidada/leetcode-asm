# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4061. Minimum Queen Moves to Reach Target
    # int minQueenMoves(int *source, int *target, int targetSize)
    # 皇后一步可到同行/同列/同对角线；否则两步一定可达（8x8 棋盘）。
    #
    # System V AMD64 ABI: rdi = source, rsi = target, edx = targetSize
    .text
    .globl minQueenMoves
minQueenMoves:
    movl (%rdi), %r8d  # sr
    movl 4(%rdi), %r9d  # sc
    movl (%rsi), %r10d  # tr
    movl 4(%rsi), %r11d  # tc
    cmpl %r10d, %r8d
    jne .LminQueenMovesnotsame
    cmpl %r11d, %r9d
    jne .LminQueenMovesnotsame
    xorl %eax, %eax
    ret
.LminQueenMovesnotsame:
    cmpl %r10d, %r8d
    je .LminQueenMovesone
    cmpl %r11d, %r9d
    je .LminQueenMovesone
    movl %r8d, %eax
    subl %r10d, %eax
    movl %eax, %ecx
    negl %ecx
    cmpl $0, %eax
    jge .LminQueenMovesdrow
    movl %ecx, %eax
.LminQueenMovesdrow:
    movl %r9d, %edx
    subl %r11d, %edx
    movl %edx, %ecx
    negl %ecx
    cmpl $0, %edx
    jge .LminQueenMovesdcol
    movl %ecx, %edx
.LminQueenMovesdcol:
    cmpl %edx, %eax
    je .LminQueenMovesone
    movl $2, %eax
    ret
.LminQueenMovesone:
    movl $1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

