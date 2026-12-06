; LeetCode 3774. Absolute Difference Between Maximum and Minimum K Elements
; int absDifference(int *nums, int numsSize, int k)
; 复制后升序排序，前 k 个之和是最小 k 元素之和，后 k 个之和是最大 k 元素之和，取绝对差。
;
; System V AMD64 ABI

default rel

section .bss
align 8
ad_buf:
    resd 128

section .text
global absDifference
absDifference:
    lea     r8, [rel ad_buf]
    xor     ecx, ecx
.copy:
    cmp     ecx, esi
    jge     .sort_setup
    mov     eax, dword [rdi + rcx * 4]
    mov     dword [r8 + rcx * 4], eax
    inc     ecx
    jmp     .copy
.sort_setup:
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .sums
    mov     r9d, dword [r8 + rcx * 4]
    mov     r10d, ecx
    dec     r10d
.inner:
    cmp     r10d, 0
    jl      .place
    mov     eax, dword [r8 + r10 * 4]
    cmp     eax, r9d
    jle     .place
    mov     dword [r8 + r10 * 4 + 4], eax
    dec     r10d
    jmp     .inner
.place:
    inc     r10d
    mov     dword [r8 + r10 * 4], r9d
    inc     ecx
    jmp     .outer
.sums:
    xor     eax, eax
    xor     ecx, ecx
.low:
    cmp     ecx, edx
    jge     .high_setup
    add     eax, dword [r8 + rcx * 4]
    inc     ecx
    jmp     .low
.high_setup:
    xor     r9d, r9d
    mov     ecx, esi
    sub     ecx, edx
.high:
    cmp     ecx, esi
    jge     .done
    add     r9d, dword [r8 + rcx * 4]
    inc     ecx
    jmp     .high
.done:
    sub     r9d, eax
    mov     eax, r9d
    jge     .ret
    neg     eax
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
