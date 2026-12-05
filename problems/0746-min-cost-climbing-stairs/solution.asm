; LeetCode 746. Min Cost Climbing Stairs
; int minCostClimbingStairs(int *cost, int costSize)
; 滚动 DP：dp[i] = cost[i] + min(dp[i-1], dp[i-2])。
;
; System V AMD64 ABI: rdi = cost, esi = costSize, 返回值 eax

default rel

section .text
global minCostClimbingStairs
minCostClimbingStairs:
    mov     eax, dword [rdi]        ; prev2 = cost[0]
    mov     edx, dword [rdi + 4]    ; prev1 = cost[1]
    mov     ecx, 2

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, edx
    cmp     r8d, eax
    cmovg   r8d, eax                ; min(prev1, prev2)
    add     r8d, dword [rdi + rcx*4]
    mov     eax, edx
    mov     edx, r8d
    inc     ecx
    jmp     .loop

.done:
    mov     r8d, edx
    cmp     r8d, eax
    cmovg   r8d, eax
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
