; LeetCode 459. Repeated Substring Pattern
; bool repeatedSubstringPattern(char *s)
; 枚举长度 l 并检查 n 能被 l 整除且对所有 i 满足 s[i] == s[i-l]。
;
; System V AMD64 ABI

default rel

section .text
global repeatedSubstringPattern
repeatedSubstringPattern:
    xor     eax, eax
.slen:
    cmp     byte [rdi + rax], 0
    je      .got
    inc     eax
    jmp     .slen
.got:
    mov     r8d, eax
    mov     ecx, 1
.outer:
    mov     edx, ecx
    shl     edx, 1
    cmp     edx, r8d
    jg      .no
    mov     eax, r8d
    xor     edx, edx
    div     ecx
    test    edx, edx
    jnz     .next_l
    mov     r9d, ecx
.chk:
    cmp     r9d, r8d
    jge     .yes
    mov     r10d, r9d
    sub     r10d, ecx
    mov     al, byte [rdi + r9]
    cmp     al, byte [rdi + r10]
    jne     .next_l
    inc     r9d
    jmp     .chk
.next_l:
    inc     ecx
    jmp     .outer
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
