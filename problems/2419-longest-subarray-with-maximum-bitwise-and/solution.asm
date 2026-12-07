; LeetCode 2419. Longest Subarray With Maximum Bitwise AND
; int longestSubarray(int *nums, int numsSize)
; 子数组按位与的最大值一定等于数组最大值，因此答案是最大值连续出现的最长长度。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global longestSubarray
longestSubarray:
    ; 先找最大值
    xor     r8d, r8d
    xor     ecx, ecx
.max_loop:
    cmp     ecx, esi
    jge     .run_setup
    mov     eax, dword [rdi + rcx * 4]
    cmp     eax, r8d
    jle     .max_next
    mov     r8d, eax
.max_next:
    inc     ecx
    jmp     .max_loop

.run_setup:
    xor     r9d, r9d                ; 当前连续长度
    xor     r10d, r10d              ; 最长连续长度
    xor     ecx, ecx
.run_loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx * 4]
    cmp     eax, r8d
    jne     .reset
    inc     r9d
    cmp     r9d, r10d
    jle     .run_next
    mov     r10d, r9d
    jmp     .run_next
.reset:
    xor     r9d, r9d
.run_next:
    inc     ecx
    jmp     .run_loop

.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
