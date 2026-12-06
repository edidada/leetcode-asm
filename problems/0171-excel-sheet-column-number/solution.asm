; LeetCode 171. Excel Sheet Column Number
; int titleToNumber(char *columnTitle)
; 从左到右把字母当 26 进制累加。
;
; System V AMD64 ABI

default rel

section .text
global titleToNumber
titleToNumber:
    xor     eax, eax
.loop:
    movzx   edx, byte [rdi]
    test    dl, dl
    jz      .done
    imul    eax, eax, 26
    sub     edx, 64
    add     eax, edx
    inc     rdi
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
