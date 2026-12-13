; LeetCode 459. Repeated Substring Pattern
; bool repeatedSubstringPattern(char *s)
;
; 枚举能整除长度的子串长度 d，检查 s[i] == s[i-d]。

default rel

section .text

global repeatedSubstringPattern
repeatedSubstringPattern:
    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .lend
    inc     ecx
    jmp     .len
.lend:
    mov     r8d, ecx
    cmp     r8d, 2
    jl      .no
    mov     r9d, 1
.dloop:
    lea     eax, [r9 + r9]
    cmp     eax, r8d
    jg      .no
    mov     eax, r8d
    xor     edx, edx
    div     r9d
    test    edx, edx
    jnz     .dnext
    xor     ecx, ecx
.cl:
    cmp     ecx, r8d
    jge     .yes
    mov     r10d, ecx
    sub     r10d, r9d
    js      .cn
    movzx   eax, byte [rdi + rcx]
    movzx   edx, byte [rdi + r10]
    cmp     eax, edx
    jne     .dnext
.cn:
    inc     ecx
    jmp     .cl
.dnext:
    inc     r9d
    jmp     .dloop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret
