; LeetCode 153. Find Minimum in Rotated Sorted Array
; int findMin(int *nums, int numsSize)
;
; 二分：nums[mid] 与 nums[hi] 比较决定收缩方向。

default rel

section .text

global findMin
findMin:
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
    jle     .left
    mov     ecx, eax
    inc     ecx
    jmp     .l
.left:
    mov     edx, eax
    jmp     .l
.d:
    mov     eax, [rdi + rcx*4]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits