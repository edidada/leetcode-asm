; LeetCode 35. Search Insert Position
; int searchInsert(int *nums, int numsSize, int target)
; 二分查找；找不到时 lo 就是插入位置。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target

default rel

section .text
global searchInsert
searchInsert:
    xor     eax, eax                ; lo = 0
    mov     ecx, esi                ; hi = n (exclusive)

.loop:
    cmp     eax, ecx
    jge     .done
    lea     r8d, [rax + rcx]
    sar     r8d, 1                  ; mid
    mov     r9d, dword [rdi + r8*4]
    cmp     r9d, edx
    je      .found
    jl      .go_right
    mov     ecx, r8d                ; hi = mid
    jmp     .loop

.go_right:
    lea     eax, [r8 + 1]           ; lo = mid + 1
    jmp     .loop

.found:
    mov     eax, r8d

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
