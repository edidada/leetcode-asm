; LeetCode 1403. Minimum Subsequence in Non-Increasing Order
; int *minSubsequence(int *nums, int numsSize, int *returnSize)
; 将数组降序排序，依次取前缀，直到前缀和严格大于剩余元素之和。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
minsub_result:
    resd 1000

section .text
global minSubsequence
minSubsequence:
    lea     r11, [rel minsub_result]
    test    esi, esi
    jle     .empty

    xor     ecx, ecx
.copy:
    cmp     ecx, esi
    jge     .sort_setup
    mov     eax, dword [rdi + rcx*4]
    mov     dword [r11 + rcx*4], eax
    inc     ecx
    jmp     .copy

.sort_setup:
    xor     ecx, ecx
.sort_outer:
    mov     eax, esi
    dec     eax
    cmp     ecx, eax
    jge     .total_setup
    mov     r8d, ecx                ; 最大元素下标
    mov     r9d, ecx
    inc     r9d
.sort_inner:
    cmp     r9d, esi
    jge     .sort_swap
    mov     eax, dword [r11 + r9*4]
    cmp     eax, dword [r11 + r8*4]
    jle     .sort_skip
    mov     r8d, r9d
.sort_skip:
    inc     r9d
    jmp     .sort_inner
.sort_swap:
    mov     eax, dword [r11 + rcx*4]
    mov     r10d, dword [r11 + r8*4]
    mov     dword [r11 + rcx*4], r10d
    mov     dword [r11 + r8*4], eax
    inc     ecx
    jmp     .sort_outer

.total_setup:
    xor     r8d, r8d                ; 总和
    xor     ecx, ecx
.total_loop:
    cmp     ecx, esi
    jge     .prefix_setup
    add     r8d, dword [r11 + rcx*4]
    inc     ecx
    jmp     .total_loop

.prefix_setup:
    xor     r9d, r9d                ; 前缀和
    xor     ecx, ecx
.prefix_loop:
    cmp     ecx, esi
    jge     .done
    add     r9d, dword [r11 + rcx*4]
    inc     ecx
    lea     eax, [r9 + r9]
    cmp     eax, r8d
    jle     .prefix_loop

.done:
    mov     dword [rdx], ecx
    mov     rax, r11
    ret

.empty:
    mov     dword [rdx], 0
    mov     rax, r11
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
