; LeetCode 504. Base 7
; char *convertToBase7(int num)
;
; 从缓冲区尾部向前写余数，再补负号。

default rel

section .bss
buf504: resb 64

section .text

global convertToBase7
convertToBase7:
    mov     eax, edi
    lea     rdi, [buf504 + 20]
    mov     byte [rdi], 0
    xor     ecx, ecx
    test    eax, eax
    jns     .pos
    mov     ecx, 1
    neg     eax
.pos:
    mov     r8d, 7
.dl:
    xor     edx, edx
    div     r8d
    add     dl, 48
    dec     rdi
    mov     [rdi], dl
    test    eax, eax
    jnz     .dl
    test    ecx, ecx
    jz      .done
    dec     rdi
    mov     byte [rdi], 45
.done:
    mov     rax, rdi
    ret
