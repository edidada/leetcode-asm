; LeetCode 3750. Minimum Number of Flips to Reverse Binary String
; int minFlips(int n)
; 把二进制位取出后，逐对比较首尾位，每一对不相同的位两侧都需要各翻转一次。
;
; System V AMD64 ABI

default rel

section .bss
align 8
fl_bits:
    resd 64

section .text
global minFlips
minFlips:
    lea     r8, [rel fl_bits]
    mov     eax, edi
    xor     ecx, ecx
    mov     r9d, 2
.extract:
    test    eax, eax
    jz      .extract_done
    xor     edx, edx
    div     r9d
    mov     dword [r8 + rcx * 4], edx
    inc     ecx
    jmp     .extract
.extract_done:
    mov     r10d, ecx
    xor     eax, eax
    xor     edx, edx
.loop:
    mov     r11d, r10d
    shr     r11d, 1
    cmp     edx, r11d
    jge     .done
    mov     ecx, r10d
    dec     ecx
    sub     ecx, edx
    mov     r9d, dword [r8 + rdx * 4]
    cmp     r9d, dword [r8 + rcx * 4]
    je      .next
    add     eax, 2
.next:
    inc     edx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
