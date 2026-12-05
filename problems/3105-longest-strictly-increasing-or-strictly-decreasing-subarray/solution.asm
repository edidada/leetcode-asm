; LeetCode 3105. Longest Strictly Increasing or Strictly Decreasing Subarray
; int longestMonotonicSubarray(int *nums, int numsSize)
; 一次遍历同时维护当前严格递增、严格递减的连续长度，并记录最大值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global longestMonotonicSubarray
longestMonotonicSubarray:
    xor     eax, eax                ; best
    test    esi, esi
    jle     .done
    mov     eax, 1                  ; best = 1
    mov     ecx, 1                  ; increasing run
    mov     edx, 1                  ; decreasing run
    mov     r8d, 1                  ; index

.loop:
    cmp     r8d, esi
    jge     .done
    mov     r9d, dword [rdi + r8*4]     ; current
    mov     r10d, dword [rdi + r8*4 - 4] ; previous

    cmp     r9d, r10d
    jle     .not_increasing
    inc     ecx
    jmp     .check_decreasing
.not_increasing:
    mov     ecx, 1

.check_decreasing:
    cmp     r9d, r10d
    jge     .not_decreasing
    inc     edx
    jmp     .update
.not_decreasing:
    mov     edx, 1

.update:
    cmp     ecx, eax
    jle     .check_dec_best
    mov     eax, ecx
.check_dec_best:
    cmp     edx, eax
    jle     .next
    mov     eax, edx
.next:
    inc     r8d
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
