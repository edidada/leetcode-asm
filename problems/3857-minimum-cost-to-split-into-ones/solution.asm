; LeetCode 3857. Minimum Cost to Split into Ones
; int minCost(int n)
; 最优策略每次只剥下一个 1，代价依次为 (n-1)+(n-2)+...+1 = n*(n-1)/2。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global minCost
minCost:
    mov     eax, edi
    mov     edx, eax
    dec     edx
    imul    eax, edx
    shr     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits