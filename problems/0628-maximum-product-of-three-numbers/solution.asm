; LeetCode 628. Maximum Product of Three Numbers
; int maximumProduct(int *nums, int numsSize)
; 最大乘积只可能来自最大的三个数，或最大数乘以最小的两个负数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maximumProduct
maximumProduct:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rax, -1000000000000000000
    mov     r8, rax                 ; max1
    mov     r9, rax                 ; max2
    mov     r10, rax                ; max3
    neg     rax
    mov     r11, rax                ; min1
    mov     r12, rax                ; min2

    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .compute
    movsxd  r13, dword [rdi + rcx*4]

    cmp     r13, r8
    jle     .try_max2
    mov     r10, r9
    mov     r9, r8
    mov     r8, r13
    jmp     .mins
.try_max2:
    cmp     r13, r9
    jle     .try_max3
    mov     r10, r9
    mov     r9, r13
    jmp     .mins
.try_max3:
    cmp     r13, r10
    jle     .mins
    mov     r10, r13

.mins:
    cmp     r13, r11
    jge     .try_min2
    mov     r12, r11
    mov     r11, r13
    jmp     .next
.try_min2:
    cmp     r13, r12
    jge     .next
    mov     r12, r13

.next:
    inc     ecx
    jmp     .loop

.compute:
    mov     r14, r8
    imul    r14, r9
    imul    r14, r10                ; max1 * max2 * max3

    mov     r15, r8
    imul    r15, r11
    imul    r15, r12                ; max1 * min1 * min2

    cmp     r15, r14
    cmovg   r14, r15
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
