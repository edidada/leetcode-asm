; LeetCode 2048. Next Greater Numerically Balanced Number
; int nextBeautifulNumber(int n)
; 从 n + 1 开始暴力检查：每个出现的数字 d 必须恰好出现 d 次。
;
; System V AMD64 ABI: edi = n

default rel

section .bss
align 4
beauty_digit_counts:
    resd 10

section .text
global nextBeautifulNumber
nextBeautifulNumber:
    mov     r9d, edi

.try_next:
    inc     r9d
    lea     r10, [rel beauty_digit_counts]
    xor     ecx, ecx
.clear:
    mov     dword [r10 + rcx*4], 0
    inc     ecx
    cmp     ecx, 10
    jl      .clear

    mov     eax, r9d
.count_digits:
    test    eax, eax
    jz      .verify
    xor     edx, edx
    mov     ecx, 10
    div     ecx
    inc     dword [r10 + rdx*4]
    jmp     .count_digits

.verify:
    xor     ecx, ecx
.check_digit:
    mov     eax, dword [r10 + rcx*4]
    test    eax, eax
    jz      .check_next
    cmp     eax, ecx
    jne     .try_next
.check_next:
    inc     ecx
    cmp     ecx, 10
    jl      .check_digit

    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
