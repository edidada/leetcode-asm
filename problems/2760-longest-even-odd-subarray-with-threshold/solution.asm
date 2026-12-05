; LeetCode 2760. Longest Even Odd Subarray With Threshold
; int longestAlternatingSubarray(int *nums, int numsSize, int threshold)
; 枚举每个起点 l：要求 nums[l] 为偶数且不超过 threshold；
; 然后向右扩展，相邻元素奇偶性必须不同且都不超过 threshold。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = threshold

default rel

section .text
global longestAlternatingSubarray
longestAlternatingSubarray:
    xor     eax, eax                ; 最长长度
    xor     ecx, ecx                ; 起点 l

.outer:
    cmp     ecx, esi
    jge     .done

    mov     r8d, dword [rdi + rcx*4]
    cmp     r8d, edx
    jg      .next_l
    test    r8d, 1
    jnz     .next_l                 ; 起点必须是偶数

    mov     r9d, 1                  ; 当前长度
    mov     r10d, ecx               ; 当前下标

.inner:
    inc     r10d
    cmp     r10d, esi
    jge     .check
    mov     r11d, dword [rdi + r10*4]
    cmp     r11d, edx
    jg      .check
    xor     r11d, dword [rdi + r10*4 - 4]
    test    r11d, 1
    jz      .check                  ; 奇偶性相同，不能扩展
    inc     r9d
    jmp     .inner

.check:
    cmp     r9d, eax
    jle     .next_l
    mov     eax, r9d

.next_l:
    inc     ecx
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
