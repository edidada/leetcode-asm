; LeetCode 704. Binary Search
; int search(int *nums, int numsSize, int target)
; 标准二分查找，返回下标或 -1。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target

default rel

section .text
global search
search:
    xor     eax, eax                ; lo = 0
    lea     ecx, [rsi - 1]          ; hi = numsSize - 1

.loop:
    cmp     eax, ecx
    jg      .not_found
    lea     r8d, [rax + rcx]
    sar     r8d, 1                  ; mid = (lo + hi) / 2
    mov     r9d, dword [rdi + r8*4]
    cmp     r9d, edx
    je      .found
    jl      .go_right
    lea     ecx, [r8 - 1]           ; hi = mid - 1
    jmp     .loop

.go_right:
    lea     eax, [r8 + 1]           ; lo = mid + 1
    jmp     .loop

.found:
    mov     eax, r8d
    ret

.not_found:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
