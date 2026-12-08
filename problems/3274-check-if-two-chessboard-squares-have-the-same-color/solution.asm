; LeetCode 3274. Check if Two Chessboard Squares Have the Same Color
; bool checkTwoChessboards(char *coordinate1, char *coordinate2)
; 棋盘格颜色由 (列 + 行) 的奇偶性决定，两者奇偶性相同即同色。
;
; System V AMD64 ABI: rdi = coordinate1, rsi = coordinate2, 返回值 eax

default rel

section .text
global checkTwoChessboards
checkTwoChessboards:
    movzx   eax, byte [rdi]
    sub     eax, 97                 ; 'a'
    movzx   ecx, byte [rdi + 1]
    sub     ecx, 49                 ; '1'
    add     eax, ecx
    movzx   edx, byte [rsi]
    sub     edx, 97
    movzx   ecx, byte [rsi + 1]
    sub     ecx, 49
    add     edx, ecx
    xor     eax, edx
    and     eax, 1
    xor     eax, 1                  ; 奇偶相同返回 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
