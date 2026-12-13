; LeetCode 521. Longest Uncommon Subsequence I
; int findLUSlength(char *a, char *b)
;
; 两串不同则答案是较长串的长度，相同则不存在非常见子序列，返回 -1。

default rel

section .text

global findLUSlength
findLUSlength:
    xor     ecx, ecx
.cmp:
    movzx   eax, byte [rdi + rcx]
    movzx   edx, byte [rsi + rcx]
    cmp     eax, edx
    jne     .diff
    test    eax, eax
    jz      .same
    inc     ecx
    jmp     .cmp
.diff:
    xor     ecx, ecx
.l1:
    cmp     byte [rdi + rcx], 0
    je      .l1d
    inc     ecx
    jmp     .l1
.l1d:
    mov     eax, ecx
    xor     ecx, ecx
.l2:
    cmp     byte [rsi + rcx], 0
    je      .l2d
    inc     ecx
    jmp     .l2
.l2d:
    cmp     eax, ecx
    jge     .ret
    mov     eax, ecx
.ret:
    ret
.same:
    mov     eax, -1
    ret
