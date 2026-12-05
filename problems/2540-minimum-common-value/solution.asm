; LeetCode 2540. Minimum Common Value
; int getCommon(int *nums1, int nums1Size, int *nums2, int nums2Size)
; 两个数组均有序，用双指针寻找最小公共值，找不到返回 -1。
;
; System V AMD64 ABI: rdi = nums1, esi = nums1Size, rdx = nums2, ecx = nums2Size

default rel

section .text
global getCommon
getCommon:
    mov     r8d, ecx                ; nums2Size
    xor     eax, eax                ; i = 0
    xor     ecx, ecx                ; j = 0

.loop:
    cmp     eax, esi
    jge     .none
    cmp     ecx, r8d
    jge     .none
    mov     r9d, dword [rdi + rax*4]
    mov     r10d, dword [rdx + rcx*4]
    cmp     r9d, r10d
    je      .found
    jl      .advance_i
    inc     ecx
    jmp     .loop
.advance_i:
    inc     eax
    jmp     .loop

.found:
    mov     eax, r9d
    ret
.none:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
