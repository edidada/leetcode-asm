; LeetCode 53. Maximum Subarray
; int maxSubArray(int *nums, int numsSize)
; Kadane 算法：cur = max(nums[i], cur + nums[i])。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maxSubArray
maxSubArray:
    mov     eax, dword [rdi]        ; best
    mov     edx, eax                ; cur
    mov     ecx, 1

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4]
    lea     r9d, [rdx + r8]
    cmp     r9d, r8d
    cmovl   r9d, r8d                ; cur = max(cur + x, x)
    mov     edx, r9d
    cmp     edx, eax
    cmovg   eax, edx
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
