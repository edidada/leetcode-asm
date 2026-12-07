; LeetCode 89. Gray Code
; int *grayCode(int n, int *returnSize)
; 逐项计算 i ^ (i >> 1)。
;
; System V AMD64 ABI: edi = n, rsi = returnSize

default rel

section .bss
align 4
gc_res:
    resd 4096

section .text
global grayCode
grayCode:
    mov     r10, rsi
    mov     r9d, 1
    mov     r8d, edi
.shift:
    test    r8d, r8d
    jz      .shift_done
    shl     r9d, 1
    dec     r8d
    jmp     .shift
.shift_done:
    mov     dword [r10], r9d
    lea     r8, [rel gc_res]
    xor     edx, edx
.loop:
    cmp     edx, r9d
    jge     .done
    mov     eax, edx
    mov     r11d, edx
    shr     r11d, 1
    xor     eax, r11d
    mov     dword [r8 + rdx * 4], eax
    inc     edx
    jmp     .loop
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
