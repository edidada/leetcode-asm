; LeetCode 521. Longest Uncommon Subsequence I
; int findLUSlength(char *a, char *b)
;
; 两串相同则无非常见子序列（-1），否则较长者本身即是答案。

default rel

section .text

global findLUSlength
findLUSlength:
    push    rbx
    mov     rbx, rsi
    xor     ecx, ecx
.cmp:
    movsx   eax, byte [rdi + rcx]
    movsx   edx, byte [rbx + rcx]
    cmp     eax, edx
    jne     .diff
    test    eax, eax
    jz      .same
    inc     ecx
    jmp     .cmp
.diff:
    ; 长度
    xor     ecx, ecx
.la:
    cmp     byte [rdi + rcx], 0
    je      .lad
    inc     ecx
    jmp     .la
.lad:
    xor     edx, edx
.lb:
    cmp     byte [rbx + rdx], 0
    je      .lbd
    inc     edx
    jmp     .lb
.lbd:
    mov     eax, ecx
    cmp     eax, edx
    jge     .ret
    mov     eax, edx
.ret:
    pop     rbx
    ret
.same:
    mov     eax, -1
    pop     rbx
    ret