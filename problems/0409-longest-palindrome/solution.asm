; LeetCode 409. Longest Palindrome
; int longestPalindrome(char *s)
; 统计每个字符次数，偶數部分全部可用，若有奇数次数还能放一个中心字符。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .bss
align 4
palindrome_counts:
    resd 128

section .text
global longestPalindrome
longestPalindrome:
    lea     r8, [rel palindrome_counts]
    xor     ecx, ecx
.zero:
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    cmp     ecx, 128
    jl      .zero

.scan:
    movzx   eax, byte [rdi]
    test    al, al
    jz      .sum_start
    inc     dword [r8 + rax*4]
    inc     rdi
    jmp     .scan

.sum_start:
    xor     eax, eax                ; length
    xor     edx, edx                ; odd flag
    xor     ecx, ecx
.sum:
    cmp     ecx, 128
    jge     .done
    mov     r9d, dword [r8 + rcx*4]
    test    r9d, r9d
    jz      .next
    mov     r10d, r9d
    and     r10d, -2                ; c & ~1
    add     eax, r10d
    test    r9d, 1
    jz      .next
    mov     edx, 1
.next:
    inc     ecx
    jmp     .sum

.done:
    add     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
