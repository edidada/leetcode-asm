; LeetCode 389. Find the Difference
; char findTheDifference(char *s, char *t)
; 把两个字符串的所有字符异或，剩下的就是多出来的字符。
;
; System V AMD64 ABI: rdi = s, rsi = t, 返回值 al

default rel

section .text
global findTheDifference
findTheDifference:
    xor     eax, eax

.loop_s:
    mov     dl, byte [rdi]
    test    dl, dl
    jz      .loop_t
    xor     al, dl
    inc     rdi
    jmp     .loop_s

.loop_t:
    mov     dl, byte [rsi]
    test    dl, dl
    jz      .done
    xor     al, dl
    inc     rsi
    jmp     .loop_t

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
