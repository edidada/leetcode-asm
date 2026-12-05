; LeetCode 3550. Smallest Index With Digit Sum Equal to Index
; int smallestIndex(int *nums, int numsSize)
; 从左到右检查每个元素，返回第一个数位和等于下标的位置，否则返回 -1。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global smallestIndex
smallestIndex:
    xor     ecx, ecx                ; i = 0

.outer:
    cmp     ecx, esi
    jge     .not_found
    mov     eax, dword [rdi + rcx*4]
    xor     r8d, r8d                ; digit sum
.digit_loop:
    test    eax, eax
    jz      .check
    xor     edx, edx
    mov     r9d, 10
    div     r9d                     ; edx = digit
    add     r8d, edx
    jmp     .digit_loop
.check:
    cmp     r8d, ecx
    je      .found
    inc     ecx
    jmp     .outer

.found:
    mov     eax, ecx
    ret

.not_found:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
