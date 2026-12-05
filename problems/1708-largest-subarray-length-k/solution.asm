; LeetCode 1708. Largest Subarray Length K
; int *largestSubarray(int *nums, int numsSize, int k, int *returnSize)
; 比较所有长度为 k 的子数组首元素，返回首元素最大（相同取最左）的子数组指针。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize

default rel

section .text
global largestSubarray
largestSubarray:
    mov     dword [rcx], edx        ; *returnSize = k
    xor     eax, eax                ; best start = 0
    mov     r9d, esi
    sub     r9d, edx                ; last start = numsSize - k
    mov     r8d, 1                  ; start = 1

.loop:
    cmp     r8d, r9d
    jg      .done
    mov     r10d, dword [rdi + r8*4]
    cmp     r10d, dword [rdi + rax*4]
    jle     .skip
    mov     eax, r8d

.skip:
    inc     r8d
    jmp     .loop

.done:
    lea     rax, [rdi + rax*4]      ; 指向 nums[best]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
