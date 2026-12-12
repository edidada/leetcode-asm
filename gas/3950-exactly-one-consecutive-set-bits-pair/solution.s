# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3950. Exactly One Consecutive Set Bits Pair
    # bool consecutiveSetBits(int n)
    # 逐位检查 (n >> i) & 3 是否等于 3，统计出相邻同时为 1 的对数，等于 1 才为真。
    #
    # System V AMD64 ABI: edi = n
    .text
    .globl consecutiveSetBits
consecutiveSetBits:
    movl %edi, %eax
    xorl %r8d, %r8d  # 对数
    xorl %ecx, %ecx  # 位移
.LconsecutiveSetBitsloop:
    testl %eax, %eax
    jz .LconsecutiveSetBitsdone
    movl %edi, %edx
    shrl %cl, %edx
    andl $3, %edx
    cmpl $3, %edx
    jne .LconsecutiveSetBitsnext
    incl %r8d
.LconsecutiveSetBitsnext:
    incl %ecx
    shrl $1, %eax
    jmp .LconsecutiveSetBitsloop
.LconsecutiveSetBitsdone:
    xorl %eax, %eax
    cmpl $1, %r8d
    sete %al
    ret
    .section .note.GNU-stack,"",@progbits

