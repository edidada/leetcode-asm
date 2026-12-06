; LeetCode 3667. Sort Array By Absolute Value
; int *sortByAbsoluteValue(int *nums, int numsSize, int *returnSize)
; 复制到静态缓冲区后按绝对值做插入排序，绝对值相等时保持原相对顺序。
;
; System V AMD64 ABI

default rel

section .bss
align 8
av_buf:
    resd 4096

section .text
global sortByAbsoluteValue
sortByAbsoluteValue:
    lea     r8, [rel av_buf]
    xor     ecx, ecx
.copy:
    cmp     ecx, esi
    jge     .sort_setup
    mov     eax, dword [rdi + rcx * 4]
    mov     dword [r8 + rcx * 4], eax
    inc     ecx
    jmp     .copy
.sort_setup:
    mov     dword [rdx], esi
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .done
    mov     r9d, dword [r8 + rcx * 4]
    mov     r11d, r9d
    sar     r11d, 31
    xor     r9d, r11d
    sub     r9d, r11d
    mov     r11d, ecx
    dec     r11d
.inner:
    cmp     r11d, 0
    jl      .place
    mov     eax, dword [r8 + r11 * 4]
    mov     r10d, eax
    sar     r10d, 31
    xor     eax, r10d
    sub     eax, r10d
    cmp     eax, r9d
    jle     .place
    mov     eax, dword [r8 + r11 * 4]
    mov     dword [r8 + r11 * 4 + 4], eax
    dec     r11d
    jmp     .inner
.place:
    inc     r11d
    mov     eax, dword [r8 + rcx * 4]
    mov     dword [r8 + r11 * 4], eax
    inc     ecx
    jmp     .outer
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
