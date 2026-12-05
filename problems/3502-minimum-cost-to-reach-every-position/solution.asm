; LeetCode 3502. Minimum Cost to Reach Every Position
; int *minCosts(int *cost, int costSize, int *returnSize)
; 对每个位置输出从起点到该位置的最小花费，即前缀最小值。
;
; System V AMD64 ABI: rdi = cost, esi = costSize, rdx = returnSize

default rel

section .bss
align 4
min_costs_result:
    resd 512

section .text
global minCosts
minCosts:
    lea     r8, [rel min_costs_result]
    mov     dword [rdx], esi        ; *returnSize = costSize
    xor     ecx, ecx                ; i = 0
    mov     eax, 0x7fffffff         ; running minimum

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r9d, dword [rdi + rcx*4]
    cmp     r9d, eax
    jge     .store
    mov     eax, r9d
.store:
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .loop

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
