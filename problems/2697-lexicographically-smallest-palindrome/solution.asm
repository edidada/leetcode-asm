; LeetCode 2697. Lexicographically Smallest Palindrome
; char *makeSmallestPalindrome(char *s)
; 双指针把每一对字符都改成两者中较小的那个。
;
; System V AMD64 ABI: rdi = s, 返回值 rax = s

default rel

section .text
global makeSmallestPalindrome
makeSmallestPalindrome:
    mov     rax, rdi
    xor     ecx, ecx
.find_end:
    cmp     byte [rdi + rcx], 0
    je      .setup
    inc     ecx
    jmp     .find_end
.setup:
    dec     ecx
    xor     edx, edx
.loop:
    cmp     edx, ecx
    jge     .done
    mov     r8b, byte [rdi + rdx]
    mov     r9b, byte [rdi + rcx]
    cmp     r8b, r9b
    jbe     .left_smaller
    mov     byte [rdi + rdx], r9b
    jmp     .next
.left_smaller:
    mov     byte [rdi + rcx], r8b
.next:
    inc     edx
    dec     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
