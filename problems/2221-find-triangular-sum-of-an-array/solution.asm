; LeetCode 2221. Find Triangular Sum of an Array
; int triangularSum(int *nums, int numsSize)
; 直接模拟：复制一份到静态缓冲，每轮用相邻两数之和（对 10 取模）覆盖，
; 长度减一，直到只剩一个数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 4
tri_buf: resd 10000

section .text
global triangularSum
triangularSum:
    lea     r8, [rel tri_buf]
    xor     ecx, ecx
.copy:
    cmp     ecx, esi
    jge     .copied
    mov     eax, dword [rdi + rcx*4]
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .copy

.copied:
.outer:
    cmp     esi, 1
    jle     .finish
    xor     ecx, ecx
    mov     edx, esi
    dec     edx
.inner:
    cmp     ecx, edx
    jge     .inner_done
    mov     eax, dword [r8 + rcx*4]
    add     eax, dword [r8 + rcx*4 + 4]
    cmp     eax, 10
    jl      .store
    sub     eax, 10
.store:
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .inner
.inner_done:
    dec     esi
    jmp     .outer

.finish:
    mov     eax, dword [r8]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
