; LeetCode 350. Intersection of Two Arrays II
; int *intersect(int *nums1, int nums1Size, int *nums2, int nums2Size,
;                int *returnSize)
; 统计 nums1 中每个值的出现次数，再扫描 nums2 依次消耗。
;
; System V AMD64 ABI: rdi = nums1, esi = n1, rdx = nums2, ecx = n2, r8 = returnSize

default rel

section .bss
align 4
intersect_counts:
    resd 1001
intersect_result:
    resd 1000

section .text
global intersect
intersect:
    lea     r10, [rel intersect_counts]
    xor     eax, eax
.zero:
    mov     dword [r10 + rax*4], 0
    inc     eax
    cmp     eax, 1001
    jl      .zero

    xor     eax, eax
.count:
    cmp     eax, esi
    jge     .scan
    mov     r11d, dword [rdi + rax*4]
    inc     dword [r10 + r11*4]
    inc     eax
    jmp     .count

.scan:
    lea     r9, [rel intersect_result]
    xor     edi, edi                ; result count
    xor     eax, eax
.loop:
    cmp     eax, ecx
    jge     .done
    mov     r11d, dword [rdx + rax*4]
    cmp     dword [r10 + r11*4], 0
    jle     .skip
    dec     dword [r10 + r11*4]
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
