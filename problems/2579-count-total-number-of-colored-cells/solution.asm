; LeetCode 2579. Count Total Number of Colored Cells
; long long coloredCells(int n)
; 第 n 分钟新增 4(n-1) 个格子，累加得到总数 1 + 2n(n-1)。
;
; System V AMD64 ABI: edi = n, 返回值 rax

default rel

section .text
global coloredCells
coloredCells:
    movsxd  rax, edi
    mov     rcx, rax
    dec     rcx                     ; n - 1
    imul    rax, rcx                ; n(n - 1)
    add     rax, rax
    inc     rax                     ; 1 + 2n(n - 1)
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
