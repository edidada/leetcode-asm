; LeetCode 392. Is Subsequence
; bool isSubsequence(char *s, char *t)
; 双指针：按顺序在 t 中匹配 s 的每个字符。
;
; System V AMD64 ABI: rdi = s, rsi = t, 返回值 al

default rel

section .text
global isSubsequence
isSubsequence:
.loop:
    mov     al, byte [rdi]
    test    al, al
    jz      .true

.scan:
    mov     dl, byte [rsi]
    test    dl, dl
    jz      .false
    inc     rsi
    cmp     dl, al
    jne     .scan

    inc     rdi
    jmp     .loop

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
