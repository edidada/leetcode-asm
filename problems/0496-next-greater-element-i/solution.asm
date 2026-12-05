; LeetCode 496. Next Greater Element I
; int *nextGreaterElement(int *nums1, int nums1Size,
;                         int *nums2, int nums2Size, int *returnSize)
; 对 nums1 的每个元素，在 nums2 中找到它并向右找第一个更大的值。
;
; System V AMD64 ABI: rdi = nums1, esi = n1, rdx = nums2, ecx = n2, r8 = returnSize

default rel

section .bss
align 4
next_greater_result:
    resd 1000

section .text
global nextGreaterElement
nextGreaterElement:
    push    rbx
    lea     r9, [rel next_greater_result]
    mov     dword [r8], esi
    xor     r10d, r10d              ; output index
    xor     eax, eax                ; nums1 index

.outer:
    cmp     eax, esi
    jge     .done
    mov     r11d, dword [rdi + rax*4] ; target
    xor     r8d, r8d                ; nums2 index

.find:
    cmp     r8d, ecx
    jge     .not_found
    cmp     dword [rdx + r8*4], r11d
    je      .scan_right
    inc     r8d
    jmp     .find

.scan_right:
    inc     r8d
    cmp     r8d, ecx
    jge     .not_found
    mov     ebx, dword [rdx + r8*4]
    cmp     ebx, r11d
    jle     .scan_right
    mov     dword [r9 + r10*4], ebx
    inc     r10d
    jmp     .next

.not_found:
    mov     dword [r9 + r10*4], -1
    inc     r10d

.next:
    inc     eax
    jmp     .outer

.done:
    mov     rax, r9
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
