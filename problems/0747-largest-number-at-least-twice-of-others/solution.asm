; LeetCode 747. Largest Number At Least Twice of Others
; int dominantIndex(int *nums, int numsSize)
; 维护最大值、次大值和最大值下标。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global dominantIndex
dominantIndex:
    mov     eax, dword [rdi]        ; largest
    mov     edx, -1                 ; second largest
    xor     r8d, r8d                ; largest index
    mov     r9d, 1

.loop:
    cmp     r9d, esi
    jge     .check
    mov     r10d, dword [rdi + r9*4]
    cmp     r10d, eax
    jle     .not_largest
    mov     edx, eax
    mov     eax, r10d
    mov     r8d, r9d
    jmp     .next

.not_largest:
    cmp     r10d, edx
    cmovg   edx, r10d

.next:
    inc     r9d
    jmp     .loop

.check:
    cmp     esi, 1
    je      .return_index
    lea     r10d, [rdx + rdx]
    cmp     eax, r10d
    jge     .return_index
    mov     eax, -1
    ret

.return_index:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
