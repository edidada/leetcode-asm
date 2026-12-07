; LeetCode 75. Sort Colors
; void sortColors(int *nums, int numsSize)
; 荷兰国旗三指针原地划分。
;
; System V AMD64 ABI

default rel

section .text
global sortColors
sortColors:
    xor     r8d, r8d
    xor     r9d, r9d
    mov     r10d, esi
    dec     r10d
.loop:
    cmp     r9d, r10d
    jg      .done
    mov     eax, dword [rdi + r9 * 4]
    cmp     eax, 0
    jne     .check_one
    mov     ecx, dword [rdi + r8 * 4]
    mov     dword [rdi + r8 * 4], eax
    mov     dword [rdi + r9 * 4], ecx
    inc     r8d
    inc     r9d
    jmp     .loop
.check_one:
    cmp     eax, 1
    jne     .two
    inc     r9d
    jmp     .loop
.two:
    mov     ecx, dword [rdi + r10 * 4]
    mov     dword [rdi + r10 * 4], eax
    mov     dword [rdi + r9 * 4], ecx
    dec     r10d
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
