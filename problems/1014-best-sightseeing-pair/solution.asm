; LeetCode 1014. Best Sightseeing Pair
; int maxScoreSightseeingPair(int* values, int valuesSize)
;
; 枚举右端点 j，维护左侧最大的 values[i]+i，答案取 best + values[j] - j。

section .text
global maxScoreSightseeingPair
maxScoreSightseeingPair:
    xor     eax, eax
    mov     r8d, [rdi]
    mov     ecx, 1
.l:
    cmp     ecx, esi
    jge     .d
    movsxd  rdx, ecx
    mov     r9d, [rdi + rdx*4]
    mov     r10d, r8d
    add     r10d, r9d
    sub     r10d, ecx
    cmp     r10d, eax
    jle     .nb
    mov     eax, r10d
.nb:
    mov     r10d, r9d
    add     r10d, ecx
    cmp     r10d, r8d
    jle     .nx
    mov     r8d, r10d
.nx:
    inc     ecx
    jmp     .l
.d:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits