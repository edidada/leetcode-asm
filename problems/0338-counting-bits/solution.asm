; LeetCode 338. Counting Bits
; int *countBits(int n, int *returnSize)
; result[i] = result[i >> 1] + (i & 1)。
;
; System V AMD64 ABI: edi = n, rsi = returnSize, 返回值 rax

default rel

section .bss
align 4
count_bits_buffer:
    resd 100001

section .text
global countBits
countBits:
    lea     r8, [rel count_bits_buffer]
    lea     eax, [rdi + 1]
    mov     dword [rsi], eax
    mov     dword [r8], 0
    mov     ecx, 1

.loop:
    cmp     ecx, edi
    jg      .done
    mov     edx, ecx
    shr     edx, 1
    mov     eax, dword [r8 + rdx*4]
    mov     r9d, ecx
    and     r9d, 1
    add     eax, r9d
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .loop

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
