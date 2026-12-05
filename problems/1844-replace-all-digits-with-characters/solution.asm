; LeetCode 1844. Replace All Digits with Characters
; char *replaceAllDigitsWithCharacters(char *s)
; 题目保证偶数下标是字母、奇数下标是数字；把每个数字替换为前一个字母加上该数字。
;
; System V AMD64 ABI: rdi = s, 返回值 rax = s

default rel

section .text
global replaceDigits
replaceDigits:
    mov     rax, rdi
    lea     rcx, [rdi + 1]          ; 从奇数下标开始

.loop:
    mov     dl, byte [rcx]
    test    dl, dl
    jz      .done
    mov     r8b, byte [rcx - 1]     ; 前一个字母
    sub     dl, '0'
    add     r8b, dl
    mov     byte [rcx], r8b
    add     rcx, 2                  ; 跳过下一对
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
