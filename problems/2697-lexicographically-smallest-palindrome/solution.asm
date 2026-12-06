; LeetCode 2697. Lexicographically Smallest Palindrome
; char *makeSmallestPalindrome(char *s)
; 双指针对称位置取较小字符，两处都写入较小值。
;
; System V AMD64 ABI

default rel

section .text
global makeSmallestPalindrome
makeSmallestPalindrome:
    xor     eax, eax
.slen:
    cmp     byte [rdi + rax], 0
    je      .got
    inc     eax
    jmp     .slen
.got:
    mov     r8d, eax
    xor     ecx, ecx
    mov     edx, r8d
    dec     edx
.loop:
    cmp     ecx, edx
    jge     .done
    mov     al, byte [rdi + rcx]
    mov     r9b, byte [rdi + rdx]
    cmp     al, r9b
    jbe     .keep_left
    mov     al, r9b
.keep_left:
    mov     byte [rdi + rcx], al
    mov     byte [rdi + rdx], al
    inc     ecx
    dec     edx
    jmp     .loop
.done:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
