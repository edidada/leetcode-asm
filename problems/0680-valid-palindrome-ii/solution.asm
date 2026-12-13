; LeetCode 680. Valid Palindrome II
; bool validPalindrome(char *s)
;
; 双指针比较，第一次不等时分别尝试跳过左字符或右字符。

default rel

section .text

global validPalindrome
validPalindrome:
    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .lend
    inc     ecx
    jmp     .len
.lend:
    xor     esi, esi
    lea     edx, [rcx - 1]
.main:
    cmp     esi, edx
    jge     .yes
    mov     al, [rdi + rsi]
    cmp     al, [rdi + rdx]
    jne     .skip
    inc     esi
    dec     edx
    jmp     .main
.skip:
    mov     r8d, esi
    mov     r9d, edx
    lea     esi, [r8 + 1]
    mov     edx, r9d
    call    .chk
    test    eax, eax
    jnz     .yes
    mov     esi, r8d
    lea     edx, [r9 - 1]
    call    .chk
    test    eax, eax
    jnz     .yes
    xor     eax, eax
    ret
.chk:
    cmp     esi, edx
    jge     .ok
    mov     al, [rdi + rsi]
    cmp     al, [rdi + rdx]
    jne     .bad
    inc     esi
    dec     edx
    jmp     .chk
.ok:
    mov     eax, 1
    ret
.bad:
    xor     eax, eax
    ret
.yes:
    mov     eax, 1
    ret
