# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3609. Minimum Moves to Reach Target in Grid
    # int minMoves(int sx, int sy, int tx, int ty)
    # 正向移动：记 m = max(x, y)，可移动到 (x+m, y) 或 (x, y+m)。
    # 反向从 (tx, ty) 往 (sx, sy) 推：
    #   - tx > ty 时，最后一步一定增加的是 x。
    #       * tx < 2*ty：只能减去 ty；
    #       * tx >= 2*ty：只能是 x 翻倍，要求 tx 为偶数，tx /= 2。
    #   - ty > tx 对称。
    #   - tx == ty 且不是起点：只能由 (0, ty) 或 (tx, 0) 得到。
    # 反向每步唯一，因此步数即最少步数；无法回退则返回 -1。
    #
    # System V AMD64 ABI: edi = sx, esi = sy, edx = tx, ecx = ty
    .text
    .globl minMoves
minMoves:
    movl %edx, %r8d  # tx
    movl %ecx, %r9d  # ty
    movl %edi, %r10d  # sx
    movl %esi, %r11d  # sy
    xorl %eax, %eax  # moves
.LminMovesloop:
    cmpl %r10d, %r8d
    jne .LminMovescont
    cmpl %r11d, %r9d
    jne .LminMovescont
    ret
.LminMovescont:
    cmpl %r10d, %r8d
    jl .LminMovesfail
    cmpl %r11d, %r9d
    jl .LminMovesfail
    cmpl %r9d, %r8d
    jg .LminMovesx_big
    jl .LminMovesy_big
    # tx == ty
    testl %r10d, %r10d
    jnz .LminMoveseq_sy
    xorl %r8d, %r8d  # (0, ty)
    jmp .LminMovesinc
.LminMoveseq_sy:
    testl %r11d, %r11d
    jnz .LminMovesfail
    xorl %r9d, %r9d  # (tx, 0)
    jmp .LminMovesinc
.LminMovesx_big:
    movl %r9d, %edx
    addl %edx, %edx
    cmpl %edx, %r8d
    jl .LminMovesx_sub
    testl $1, %r8d
    jnz .LminMovesfail
    shrl $1, %r8d
    jmp .LminMovesinc
.LminMovesx_sub:
    subl %r9d, %r8d
    jmp .LminMovesinc
.LminMovesy_big:
    movl %r8d, %edx
    addl %edx, %edx
    cmpl %edx, %r9d
    jl .LminMovesy_sub
    testl $1, %r9d
    jnz .LminMovesfail
    shrl $1, %r9d
    jmp .LminMovesinc
.LminMovesy_sub:
    subl %r8d, %r9d
.LminMovesinc:
    incl %eax
    jmp .LminMovesloop
.LminMovesfail:
    movl $-1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

