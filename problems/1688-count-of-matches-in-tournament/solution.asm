; LeetCode 1688. Count of Matches in Tournament
; int numberOfMatches(int n)
; 每场比赛淘汰一支队伍，n 支队伍决出冠军共需 n - 1 场。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global numberOfMatches
numberOfMatches:
    lea     eax, [rdi - 1]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
