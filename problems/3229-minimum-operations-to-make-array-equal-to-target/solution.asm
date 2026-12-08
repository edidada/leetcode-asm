; LeetCode 3229. Minimum Operations to Make Array Equal to Target
; long long minimumOperations(int *nums, int numsSize, int *target, int targetSize)
; 令 diff[i] = nums[i] - target[i]。一次区间加减只能改变一段连续区间，
; 最少操作次数等于 diff 数组（首尾补 0）所有正上升之和：
;   sum(max(0, diff[i] - diff[i-1]))，其中 diff[-1] = diff[n] = 0。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = target, rcx = targetSize

default rel

section .text
global minimumOperations
minimumOperations:
    xor     eax, eax                ; result = 0
    xor     r8d, r8d                ; prev = 0
    xor     ecx, ecx                ; i = 0

.loop:
    cmp     ecx, esi
    jge     .tail
    mov     r9d, dword [rdi + rcx*4]
    sub     r9d, dword [rdx + rcx*4]
    movsxd  r9, r9d                 ; cur = nums[i] - target[i]
    mov     r10, r9
    sub     r10, r8                 ; rise = cur - prev
    jle     .no_rise
    add     rax, r10
.no_rise:
    mov     r8, r9
    inc     ecx
    jmp     .loop

.tail:
    test    r8, r8
    jge     .done
    neg     r8                      ; 回落到 0 的正上升
    add     rax, r8
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
