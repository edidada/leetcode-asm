; LeetCode 2425. Bitwise XOR of All Pairings
; int xorAllNums(int *nums1, int nums1Size, int *nums2, int nums2Size)
; 每个元素被异或的次数等于另一数组的长度，只需根据长度奇偶累加对应的整体异或和。
;
; System V AMD64 ABI: rdi = nums1, esi = nums1Size, rdx = nums2,
;                    ecx = nums2Size, 返回值 eax

default rel

section .text
global xorAllNums
xorAllNums:
    mov     r10, rdx
    mov     r11d, ecx

    xor     r8d, r8d                ; nums1 的异或和
    xor     ecx, ecx
.loop1:
    cmp     ecx, esi
    jge     .loop2_setup
    xor     r8d, dword [rdi + rcx * 4]
    inc     ecx
    jmp     .loop1

.loop2_setup:
    xor     r9d, r9d                ; nums2 的异或和
    xor     ecx, ecx
.loop2:
    cmp     ecx, r11d
    jge     .combine
    xor     r9d, dword [r10 + rcx * 4]
    inc     ecx
    jmp     .loop2

.combine:
    xor     eax, eax
    test    r11d, 1                 ; nums2 长度为奇数，nums1 元素出现奇数次
    jz      .skip1
    xor     eax, r8d
.skip1:
    test    esi, 1                  ; nums1 长度为奇数，nums2 元素出现奇数次
    jz      .skip2
    xor     eax, r9d
.skip2:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
