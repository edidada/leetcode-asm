; LeetCode 1816. Truncate Sentence
; char *truncateSentence(char *s, int k)
; 找到第 k 个空格后把它改成字符串结束符。
;
; System V AMD64 ABI: rdi = s, esi = k, 返回值 rax = s

default rel

section .text
global truncateSentence
truncateSentence:
    mov     rax, rdi
    xor     ecx, ecx                ; space count

.loop:
    mov     dl, byte [rdi]
    test    dl, dl
    jz      .done
    cmp     dl, ' '
    jne     .next
    inc     ecx
    cmp     ecx, esi
    je      .truncate

.next:
    inc     rdi
    jmp     .loop

.truncate:
    mov     byte [rdi], 0

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
