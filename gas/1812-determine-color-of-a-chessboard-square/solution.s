# LeetCode 1812. Determine Color of a Chessboard Square
# bool squareIsWhite(char *coordinates)
# 把列号 a-h 映射为 0-7，行号 1-8 映射为 0-7；两者之和为奇数时是白格。
#
# System V AMD64 ABI: rdi = coordinates, 返回值 eax = 0/1

    .text
    .globl  squareIsWhite
    .type   squareIsWhite, @function
squareIsWhite:
    movzbl  (%rdi), %eax            # 列字母
    subl    $97, %eax               # 'a'
    movzbl  1(%rdi), %edx           # 行数字
    subl    $49, %edx               # '1'
    addl    %edx, %eax
    andl    $1, %eax
    ret
    .size   squareIsWhite, .-squareIsWhite

    .section .note.GNU-stack,"",@progbits