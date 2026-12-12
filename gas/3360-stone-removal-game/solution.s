# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3360. Stone Removal Game
    # bool canAliceWinStones(int n)
    # Alice 先移除 10 块，Bob 移除 9 块，之后交替递减；
    # 无法完成本轮移除的玩家失败。记录最后完成移除的玩家。
    #
    # System V AMD64 ABI: edi = n, 返回值 al
    .text
    .globl canAliceWinStones
canAliceWinStones:
    movl %edi, %eax  # 剩余石头
    movl $10, %ecx  # 本轮需要移除的数量
    xorl %r8d, %r8d  # 0 = Alice, 1 = Bob
    xorl %r9d, %r9d  # 最后一步是否由 Alice 完成
.LcanAliceWinStonesloop:
    cmpl %ecx, %eax
    jl .LcanAliceWinStonesdone  # 当前玩家无法移除
    subl %ecx, %eax
    xorl %r9d, %r9d
    testl %r8d, %r8d
    jnz .LcanAliceWinStonesafter
    movl $1, %r9d  # Alice 完成了这一步
.LcanAliceWinStonesafter:
    xorl $1, %r8d  # 切换玩家
    decl %ecx
    jmp .LcanAliceWinStonesloop
.LcanAliceWinStonesdone:
    movl %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

