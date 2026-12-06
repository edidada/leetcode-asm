; LeetCode 2186. Minimum Number of Steps to Make Two Strings Anagram II
; int minSteps(char *s, char *t)
; 统计 s 和 t 中各字母的频次差。对每个字母，多出来的字符都必须删除，
; 因此答案是对所有字母的频次绝对差求和。

default rel

section .bss
align 4
anagram_diff:
    resd 26

section .text
global minSteps
minSteps:
    lea     r8, [rel anagram_diff]
    xor     ecx, ecx
.clear:
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    cmp     ecx, 26
    jl      .clear

    xor     ecx, ecx
.count_s:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .count_t_init
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count_s

.count_t_init:
    xor     ecx, ecx
.count_t:
    movzx   eax, byte [rsi + rcx]
    test    al, al
    jz      .sum_init
    sub     eax, 'a'
    dec     dword [r8 + rax*4]
    inc     ecx
    jmp     .count_t

.sum_init:
    xor     eax, eax
    xor     ecx, ecx
.sum:
    cmp     ecx, 26
    jge     .done
    mov     edx, dword [r8 + rcx*4]
    test    edx, edx
    jge     .positive
    neg     edx
.positive:
    add     eax, edx
    inc     ecx
    jmp     .sum

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
