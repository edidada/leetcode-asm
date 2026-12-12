# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3274. Check if Two Chessboard Squares Have the Same Color
    # bool checkTwoChessboards(char *coordinate1, char *coordinate2)
    # 棋盘格颜色由 (列 + 行) 的奇偶性决定，两者奇偶性相同即同色。
    #
    # System V AMD64 ABI: rdi = coordinate1, rsi = coordinate2, 返回值 eax
    .text
    .globl checkTwoChessboards
checkTwoChessboards:
    movzbl (%rdi), %eax
    subl $97, %eax  # 'a'
    movzbl 1(%rdi), %ecx
    subl $49, %ecx  # '1'
    addl %ecx, %eax
    movzbl (%rsi), %edx
    subl $97, %edx
    movzbl 1(%rsi), %ecx
    subl $49, %ecx
    addl %ecx, %edx
    xorl %edx, %eax
    andl $1, %eax
    xorl $1, %eax  # 奇偶相同返回 1
    ret
    .section .note.GNU-stack,"",@progbits

