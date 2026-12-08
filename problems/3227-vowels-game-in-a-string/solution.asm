; LeetCode 3227. Vowels Game in a String
; bool doesAliceWin(char *s)
; Alice 先手，只要字符串中至少有一个元音，她就能取走包含该元音的一段并获胜；
; 没有元音时先手无法行动，Alice 输。

default rel

section .text
global doesAliceWin
doesAliceWin:
    xor     eax, eax
.loop:
    movzx   edx, byte [rdi]
    test    dl, dl
    jz      .done
    cmp     dl, 'a'
    je      .yes
    cmp     dl, 'e'
    je      .yes
    cmp     dl, 'i'
    je      .yes
    cmp     dl, 'o'
    je      .yes
    cmp     dl, 'u'
    je      .yes
    inc     rdi
    jmp     .loop
.yes:
    mov     eax, 1
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
