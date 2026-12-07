; LeetCode 318. Maximum Product of Word Lengths
; int maxProduct(char **words, int wordsSize)
; 位掩码 + 两两枚举。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize

default rel

section .bss
align 4
mp_mask:
    resd 2048
mp_len:
    resd 2048

section .text
global maxProduct
maxProduct:
    lea     r10, [rel mp_mask]
    lea     r11, [rel mp_len]
    xor     ecx, ecx
.build:
    cmp     ecx, esi
    jge     .build_done
    mov     r8, qword [rdi + rcx*8]
    xor     eax, eax
    xor     r9d, r9d
.bchars:
    movzx   edx, byte [r8 + r9]
    test    edx, edx
    jz      .bdone
    sub     edx, 97
    bts     eax, edx
    inc     r9d
    jmp     .bchars
.bdone:
    mov     dword [r10 + rcx*4], eax
    mov     dword [r11 + rcx*4], r9d
    inc     ecx
    jmp     .build
.build_done:
    xor     eax, eax            ; best
    xor     ecx, ecx            ; i
.oi:
    cmp     ecx, esi
    jge     .done
    mov     edx, ecx
    inc     edx                 ; j
.oj:
    cmp     edx, esi
    jge     .oni
    mov     r8d, dword [r10 + rcx*4]
    mov     r9d, dword [r10 + rdx*4]
    and     r9d, r8d
    jnz     .ojn
    mov     r8d, dword [r11 + rcx*4]
    imul    r8d, dword [r11 + rdx*4]
    cmp     r8d, eax
    jle     .ojn
    mov     eax, r8d
.ojn:
    inc     edx
    jmp     .oj
.oni:
    inc     ecx
    jmp     .oi
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
