; LeetCode 3560. Find Minimum Log Transportation Cost
; long long minCuttingCost(int n, int m, int k)
; 两根原木长度分别为 n、m，三辆卡车每辆最多装 k。若两根都不超过 k，
; 无需切割，花费 0。否则较长的那根必须切成 k 和 x-k 两段（总共三根），
; 花费 k * (x-k)。短的一根若也不超过 k 则原样装车。
;
; System V AMD64 ABI: edi = n, esi = m, edx = k, 返回值 rax

default rel

section .text
global minCuttingCost
minCuttingCost:
    mov     eax, edi
    cmp     esi, eax
    cmovg   eax, esi                ; x = max(n, m)
    cmp     eax, edx
    jle     .zero
    sub     eax, edx                ; x - k
    movsxd  rax, eax
    movsxd  rcx, edx
    imul    rax, rcx
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
