; LeetCode 349. Intersection of Two Arrays
; int *intersection(int *nums1, int nums1Size, int *nums2, int nums2Size,
;                   int *returnSize)
; 用标记数组记录 nums1 的值，再扫描 nums2 去重收集交集。
;
; System V AMD64 ABI: rdi = nums1, esi = n1, rdx = nums2, ecx = n2, r8 = returnSize

default rel

section .bss
intersection_seen:
    resb 1001
align 4
intersection_result:
    resd 1000

section .text
global intersection
intersection:
    lea     r10, [rel intersection_seen]
    xor     eax, eax
.zero:
    mov     byte [r10 + rax], 0
    inc     eax
    cmp     eax, 1001
    jl      .zero

    xor     eax, eax
.mark:
    cmp     eax, esi
    jge     .scan
    mov     r11d, dword [rdi + rax*4]
    mov     byte [r10 + r11], 1
    inc     eax
    jmp     .mark

.scan:
    lea     r9, [rel intersection_result]
    xor     edi, edi                ; result count
    xor     eax, eax                ; nums2 index
.loop:
    cmp     eax, ecx
    jge     .done
    mov     r11d, dword [rdx + rax*4]
    cmp     byte [r10 + r11], 0
    je      .skip
    mov     byte [r10 + r11], 0
    mov     dword [r9 + rdi*4], r11d
    inc     edi
.skip:
    inc     eax
    jmp     .loop

.done:
    mov     dword [r8], edi
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
