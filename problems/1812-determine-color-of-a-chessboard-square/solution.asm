; LeetCode 1812. Determine Color of a Chessboard Square
; bool squareIsWhite(char *coordinates)
; 把列号 a-h 映射为 0-7，行号 1-8 映射为 0-7；两者之和为奇数时是白格。
;
; System V AMD64 ABI: rdi = coordinates, 返回值 eax = 0/1

default rel

section .text
global squareIsWhite
squareIsWhite:
    movzx   eax, byte [rdi]         ; 列字母
    sub     eax, 'a'
    movzx   edx, byte [rdi + 1]     ; 行数字
    sub     edx, '1'
    add     eax, edx
    and     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
