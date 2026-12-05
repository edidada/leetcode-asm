; LeetCode 1. Two Sum
; int *twoSum(int *nums, int numsSize, int target, int *returnSize)
; 暴力枚举所有下标对，返回静态缓冲区中的两个下标。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target, rcx = returnSize

default rel

section .bss
align 4
two_sum_result:
    resd 2

section .text
global twoSum
twoSum:
    lea     r8, [rel two_sum_result]
    mov     dword [rcx], 2
    xor     r9d, r9d                ; i = 0

.outer:
    lea     r10d, [r9 + 1]          ; j = i + 1

.inner:
    cmp     r10d, esi
    jge     .next_i
    mov     eax, dword [rdi + r9*4]
    add     eax, dword [rdi + r10*4]
    cmp     eax, edx
    je      .found
    inc     r10d
    jmp     .inner

.next_i:
    inc     r9d
    cmp     r9d, esi
    jl      .outer

    mov     dword [rcx], 0          ; 题目保证有解，这里只是防御
    mov     rax, r8
    ret

.found:
    mov     dword [r8], r9d
    mov     dword [r8 + 4], r10d
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
