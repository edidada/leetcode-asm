; LeetCode 2032. Two Out of Three
; int *twoOutOfThree(int *nums1, int nums1Size, int *nums2, int nums2Size,
;                    int *nums3, int nums3Size, int *returnSize)
; 用三个布尔集合记录每个数组中出现过的值，再收集出现在至少两个集合中的值。
;
; System V AMD64 ABI:
;   rdi = nums1, esi = nums1Size, rdx = nums2, ecx = nums2Size,
;   r8 = nums3, r9d = nums3Size, [rsp+8] = returnSize

default rel

section .bss
align 4
two_result:
    resd 128
two_set1:
    resb 128
two_set2:
    resb 128
two_set3:
    resb 128

section .text
global twoOutOfThree
twoOutOfThree:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; nums1
    mov     r12d, esi               ; nums1Size
    mov     r13, rdx                ; nums2
    mov     r14d, ecx               ; nums2Size
    mov     r15, r8                 ; nums3
    mov     ebp, r9d                ; nums3Size
    ; returnSize 位于 [rsp + 8 + 48] = [rsp + 56]

    lea     rdi, [rel two_set1]
    xor     eax, eax
    mov     ecx, 128
    rep stosb
    lea     rdi, [rel two_set2]
    mov     ecx, 128
    rep stosb
    lea     rdi, [rel two_set3]
    mov     ecx, 128
    rep stosb

    lea     r10, [rel two_set1]
    xor     ecx, ecx
.fill1:
    cmp     ecx, r12d
    jge     .fill2_start
    mov     eax, dword [rbx + rcx*4]
    mov     byte [r10 + rax], 1
    inc     ecx
    jmp     .fill1

.fill2_start:
    lea     r10, [rel two_set2]
    xor     ecx, ecx
.fill2:
    cmp     ecx, r14d
    jge     .fill3_start
    mov     eax, dword [r13 + rcx*4]
    mov     byte [r10 + rax], 1
    inc     ecx
    jmp     .fill2

.fill3_start:
    lea     r10, [rel two_set3]
    xor     ecx, ecx
.fill3:
    cmp     ecx, ebp
    jge     .collect
    mov     eax, dword [r15 + rcx*4]
    mov     byte [r10 + rax], 1
    inc     ecx
    jmp     .fill3

.collect:
    lea     r10, [rel two_set1]
    lea     r11, [rel two_set2]
    lea     rdi, [rel two_set3]
    lea     r8, [rel two_result]
    xor     ecx, ecx                ; 结果个数
    mov     edx, 1                  ; 当前值（1..100）
.collect_loop:
    cmp     edx, 100
    jg      .collect_done
    movzx   eax, byte [r10 + rdx]
    movzx   esi, byte [r11 + rdx]
    add     eax, esi
    movzx   esi, byte [rdi + rdx]
    add     eax, esi
    cmp     eax, 2
    jl      .collect_next
    mov     dword [r8 + rcx*4], edx
    inc     ecx
.collect_next:
    inc     edx
    jmp     .collect_loop

.collect_done:
    mov     rax, qword [rsp + 56]
    mov     dword [rax], ecx
    mov     rax, r8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
