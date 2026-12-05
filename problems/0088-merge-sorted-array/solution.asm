; LeetCode 88. Merge Sorted Array
; void merge(int *nums1, int m, int *nums2, int n)
; 从后向前归并，避免覆盖 nums1 中尚未处理的元素。
;
; System V AMD64 ABI: rdi = nums1, esi = m, rdx = nums2, ecx = n

default rel

section .text
global merge
merge:
    lea     eax, [rsi - 1]          ; i = m - 1
    lea     r8d, [rcx - 1]          ; j = n - 1
    lea     r9d, [rsi + rcx - 1]    ; k = m + n - 1

.loop:
    test    r8d, r8d
    js      .done
    mov     r11d, dword [rdx + r8*4]
    test    eax, eax
    js      .take_nums2
    mov     r10d, dword [rdi + rax*4]
    cmp     r10d, r11d
    jle     .take_nums2

    mov     dword [rdi + r9*4], r10d
    dec     eax
    jmp     .next

.take_nums2:
    mov     dword [rdi + r9*4], r11d
    dec     r8d

.next:
    dec     r9d
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
