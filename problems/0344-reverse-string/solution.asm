; LeetCode 344. Reverse String
; void reverseString(char *s, int sSize)
; 双指针从两端向中间交换字符。
;
; System V AMD64 ABI: rdi = s, esi = sSize

default rel

section .text
global reverseString
reverseString:
    test    esi, esi
    jle     .done
    xor     ecx, ecx                ; left = 0
    lea     edx, [rsi - 1]          ; right = sSize - 1

.loop:
    cmp     ecx, edx
    jge     .done
    mov     al, byte [rdi + rcx]
    mov     r8b, byte [rdi + rdx]
    mov     byte [rdi + rcx], r8b
    mov     byte [rdi + rdx], al
    inc     ecx
    dec     edx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
