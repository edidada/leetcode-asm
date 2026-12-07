; LeetCode 209. Minimum Size Subarray Sum
; int minSubArrayLen(int target, int *nums, int numsSize)
; 滑动窗口。
;
; System V AMD64 ABI: edi = target, rsi = nums, edx = numsSize

default rel

section .text
global minSubArrayLen
minSubArrayLen:
    xor     ecx, ecx            ; left
    xor     r9d, r9d            ; window sum
    xor     r10d, r10d          ; right
    mov     r8d, 0x7fffffff     ; best
.outer:
    cmp     r10d, edx
    jge     .end
    mov     eax, dword [rsi + r10*4]
    add     r9d, eax
.inner:
    cmp     r9d, edi
    jl      .next
    mov     eax, r10d
    sub     eax, ecx
    inc     eax                 ; len = right - left + 1
    cmp     eax, r8d
    jge     .shrink
    mov     r8d, eax
.shrink:
    mov     eax, dword [rsi + rcx*4]
    sub     r9d, eax
    inc     ecx
    jmp     .inner
.next:
    inc     r10d
    jmp     .outer
.end:
    mov     eax, r8d
    cmp     eax, 0x7fffffff
    jne     .ret
    xor     eax, eax
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
