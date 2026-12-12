# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3248. Snake in Matrix
    # int finalPositionOfSnake(int n, char **commands, int commandsSize)
    # 从 (0,0) 出发模拟移动，最后返回 row * n + col。
    #
    # System V AMD64 ABI: edi = n, rsi = commands, edx = commandsSize
    .text
    .globl finalPositionOfSnake
finalPositionOfSnake:
    xorl %ecx, %ecx  # command index
    xorl %r8d, %r8d  # row
    xorl %r9d, %r9d  # col
.LfinalPositionOfSnakeloop:
    cmpl %edx, %ecx
    jge .LfinalPositionOfSnakedone
    movq (%rsi,%rcx,8), %r10
    movzbl (%r10), %eax
    cmpb $68, %al
    je .LfinalPositionOfSnakedown
    cmpb $85, %al
    je .LfinalPositionOfSnakeup
    cmpb $76, %al
    je .LfinalPositionOfSnakeleft
    # 'R'
    incl %r9d
    jmp .LfinalPositionOfSnakenext
.LfinalPositionOfSnakedown:
    incl %r8d
    jmp .LfinalPositionOfSnakenext
.LfinalPositionOfSnakeup:
    decl %r8d
    jmp .LfinalPositionOfSnakenext
.LfinalPositionOfSnakeleft:
    decl %r9d
.LfinalPositionOfSnakenext:
    incl %ecx
    jmp .LfinalPositionOfSnakeloop
.LfinalPositionOfSnakedone:
    movl %r8d, %eax
    imull %edi, %eax
    addl %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

