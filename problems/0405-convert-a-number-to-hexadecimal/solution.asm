; LeetCode 405. Convert a Number to Hexadecimal
; char *toHex(int num)
; 按 32 位无符号数处理，每次取低 4 位生成十六进制字符，最后反转。
;
; System V AMD64 ABI: edi = num, 返回值 rax

default rel

section .rodata
hex_digits:
    db "0123456789abcdef"

section .bss
hex_buffer:
    resb 9

section .text
global toHex
toHex:
    lea     r8, [rel hex_buffer]
    mov     eax, edi                ; 32-bit unsigned view
    test    eax, eax
    jnz     .convert
    mov     byte [r8], '0'
    mov     byte [r8 + 1], 0
    mov     rax, r8
    ret

.convert:
    lea     r9, [rel hex_digits]
    xor     ecx, ecx

.loop:
    test    eax, eax
    jz      .reverse
    mov     edx, eax
    and     edx, 15
    mov     dl, byte [r9 + rdx]
    mov     byte [r8 + rcx], dl
    inc     ecx
    shr     eax, 4
    jmp     .loop

.reverse:
    xor     eax, eax
    lea     edx, [rcx - 1]
.rev_loop:
    cmp     eax, edx
    jge     .finish
    mov     r10b, byte [r8 + rax]
    mov     r11b, byte [r8 + rdx]
    mov     byte [r8 + rax], r11b
    mov     byte [r8 + rdx], r10b
    inc     eax
    dec     edx
    jmp     .rev_loop

.finish:
    mov     byte [r8 + rcx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
