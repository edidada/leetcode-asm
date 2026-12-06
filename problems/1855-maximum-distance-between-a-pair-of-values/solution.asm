; LeetCode 1855. Maximum Distance Between a Pair of Values
; int maxDistance(int *nums1, int nums1Size, int *nums2, int nums2Size)
; 两个数组都非递增，使用双指针：若 nums1[i] <= nums2[j] 则更新答案并右移 j，
; 否则右移 i。
;
; System V AMD64 ABI: rdi = nums1, esi = nums1Size, rdx = nums2, ecx = nums2Size

default rel

section .text
global maxDistance
maxDistance:
    xor     eax, eax                ; i
    xor     r8d, r8d                ; j
    xor     r9d, r9d                ; best
.loop:
    cmp     eax, esi
    jge     .done
    cmp     r8d, ecx
    jge     .done
    mov     r10d, [rdi + rax*4]
    cmp     r10d, [rdx + r8*4]
    jle     .advance_j
    inc     eax
    jmp     .loop
.advance_j:
    mov     r11d, r8d
    sub     r11d, eax
    cmp     r11d, r9d
    jle     .jnext
    mov     r9d, r11d
.jnext:
    inc     r8d
    jmp     .loop
.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
