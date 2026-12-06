; LeetCode 1749. Maximum Absolute Sum of Any Subarray
; int maxAbsoluteSum(int *nums, int numsSize)
; 任意子数组和 = 两个前缀和之差，因此最大绝对值等于
; 最大前缀和 - 最小前缀和。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maxAbsoluteSum
maxAbsoluteSum:
    xor     eax, eax                ; prefix = 0
    xor     ecx, ecx                ; max prefix
    xor     edx, edx                ; min prefix
    xor     r8d, r8d                ; i
    test    esi, esi
    jle     .done

.loop:
    add     eax, dword [rdi + r8*4]
    cmp     eax, ecx
    jle     .chk_min
    mov     ecx, eax
.chk_min:
    cmp     eax, edx
    jge     .next
    mov     edx, eax
.next:
    inc     r8d
    cmp     r8d, esi
    jl      .loop

.done:
    mov     eax, ecx
    sub     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
