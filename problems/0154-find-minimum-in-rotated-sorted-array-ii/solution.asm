; LeetCode 154. Find Minimum in Rotated Sorted Array II
; int findMinII(int *nums, int numsSize)
;
; 二分 + 重复元素：nums[mid] 与 nums[hi] 相等时只能 hi--。

default rel

section .text

global findMinII
findMinII:
    xor     ecx, ecx
    mov     edx, esi
    dec     edx
.l:
    cmp     ecx, edx
    jge     .d
    mov     eax, ecx
    add     eax, edx
    shr     eax, 1
    mov     r8d, [rdi + rax*4]
    mov     r9d, [rdi + rdx*4]
    cmp     r8d, r9d
    jl      .left
    jg      .right
    dec     edx
    jmp     .l
.left:
    mov     edx, eax
    jmp     .l
.right:
    mov     ecx, eax
    inc     ecx
    jmp     .l
.d:
    mov     eax, [rdi + rcx*4]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits