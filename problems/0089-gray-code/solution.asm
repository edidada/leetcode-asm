; LeetCode 89. Gray Code
; int *grayCode(int n, int *returnSize)
; 逐项计算 i ^ (i >> 1)。
;
; System V AMD64 ABI: esi = n, rdx = returnSize

default rel

section .bss
align 4
gc_res:
    resd 4096

section .text
global grayCode
grayCode:
    mov     rcx, rdx
    mov     r9d, 1
    mov     r8d, esi
.shift:
    test    r8d, r8d
    jz      .shift_done
    shl     r9d, 1
    dec     r8d
    jmp     .shift
.shift_done:
    mov     dword [rcx], r9d
    lea     r8, [rel gc_res]
    xor     edx, edx
.loop:
    cmp     edx, r9d
    jge     .done
    mov     eax, edx
    mov     r10d, edx
    shr     r10d, 1
    xor     eax, r10d
    mov     dword [r8 + rdx * 4], eax
    inc     edx
    jmp     .loop
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
