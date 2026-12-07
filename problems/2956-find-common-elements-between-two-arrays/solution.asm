; LeetCode 2956. Find Common Elements Between Two Arrays
; int *findIntersectionValues(int *nums1, int nums1Size,
;                            int *nums2, int nums2Size, int *returnSize)
; 用两个布尔集合记录各数组出现过的值，再分别统计交集元素个数。
;
; System V AMD64 ABI: rdi = nums1, esi = nums1Size,
;                     rdx = nums2, ecx = nums2Size, r8 = returnSize

default rel

section .bss
align 1
set1:   resb 101
set2:   resb 101
align 4
common_result: resd 2

section .text
global findIntersectionValues
findIntersectionValues:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums1
    mov     r13d, esi               ; nums1Size
    mov     r14, rdx                ; nums2
    mov     r15d, ecx               ; nums2Size
    mov     rbx, r8                 ; returnSize

    ; 清空两个集合
    lea     rdi, [rel set1]
    xor     eax, eax
    mov     ecx, 101
    rep stosb
    lea     rdi, [rel set2]
    mov     ecx, 101
    rep stosb

    ; 标记 nums1
    xor     ecx, ecx
.fill1:
    cmp     ecx, r13d
    jge     .filled1
    mov     eax, dword [r12 + rcx*4]
    lea     rdi, [rel set1]
    mov     byte [rdi + rax], 1
    inc     ecx
    jmp     .fill1

.filled1:
    ; 标记 nums2
    xor     ecx, ecx
.fill2:
    cmp     ecx, r15d
    jge     .filled2
    mov     eax, dword [r14 + rcx*4]
    lea     rdi, [rel set2]
    mov     byte [rdi + rax], 1
    inc     ecx
    jmp     .fill2

.filled2:
    ; answer1: nums1 中出现在 nums2 的元素个数
    xor     r9d, r9d
    xor     ecx, ecx
.count1:
    cmp     ecx, r13d
    jge     .counted1
    mov     eax, dword [r12 + rcx*4]
    lea     rdi, [rel set2]
    cmp     byte [rdi + rax], 0
    je      .next1
    inc     r9d
.next1:
    inc     ecx
    jmp     .count1

.counted1:
    ; answer2: nums2 中出现在 nums1 的元素个数
    xor     r10d, r10d
    xor     ecx, ecx
.count2:
    cmp     ecx, r15d
    jge     .counted2
    mov     eax, dword [r14 + rcx*4]
    lea     rdi, [rel set1]
    cmp     byte [rdi + rax], 0
    je      .next2
    inc     r10d
.next2:
    inc     ecx
    jmp     .count2

.counted2:
    lea     rax, [rel common_result]
    mov     dword [rax], r9d
    mov     dword [rax + 4], r10d
    mov     dword [rbx], 2
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
