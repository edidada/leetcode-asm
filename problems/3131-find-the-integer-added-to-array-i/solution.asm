; LeetCode 3131. Find the Integer Added to Array I
; int addedInteger(int *nums1, int nums1Size, int *nums2, int nums2Size)
; 两个数组加上同一个整数 x，所以 x = min(nums2) - min(nums1)。
;
; System V AMD64 ABI: rdi = nums1, esi = nums1Size, rdx = nums2, ecx = nums2Size

default rel

section .text
global addedInteger
addedInteger:
    mov     eax, dword [rdi]            ; min1 = nums1[0]
    xor     r8d, r8d                    ; i = 0
.min1:
    inc     r8d
    cmp     r8d, esi
    jge     .min2_init
    mov     r9d, dword [rdi + r8*4]
    cmp     r9d, eax
    jge     .min1
    mov     eax, r9d
    jmp     .min1

.min2_init:
    mov     r9d, dword [rdx]            ; min2 = nums2[0]
    xor     r8d, r8d
.min2:
    inc     r8d
    cmp     r8d, ecx
    jge     .done
    mov     r10d, dword [rdx + r8*4]
    cmp     r10d, r9d
    jge     .min2
    mov     r9d, r10d
    jmp     .min2

.done:
    sub     r9d, eax                    ; min2 - min1
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
