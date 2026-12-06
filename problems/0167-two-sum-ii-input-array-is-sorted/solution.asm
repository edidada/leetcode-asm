; LeetCode 167. Two Sum II - Input Array Is Sorted
; int *twoSum(int *numbers, int numbersSize, int target, int *returnSize)
; 有序数组双指针：和偏小左移，偏大右移；返回 1-based 下标。
;
; System V AMD64 ABI

default rel

section .bss
align 4
ts2_result:
    resd 2

section .text
global twoSum
twoSum:
    mov     r11d, edx
    lea     r8, [rel ts2_result]
    mov     dword [rcx], 2
    xor     eax, eax
    mov     r9d, esi
    dec     r9d
.loop:
    cmp     eax, r9d
    jge     .none
    mov     edx, dword [rdi + rax * 4]
    mov     r10d, dword [rdi + r9 * 4]
    add     edx, r10d
    cmp     edx, r11d
    je      .found
    jl      .inc_lo
    dec     r9d
    jmp     .loop
.inc_lo:
    inc     eax
    jmp     .loop
.found:
    mov     edx, eax
    inc     edx
    mov     dword [r8], edx
    mov     edx, r9d
    inc     edx
    mov     dword [r8 + 4], edx
    mov     rax, r8
    ret
.none:
    mov     dword [rcx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
