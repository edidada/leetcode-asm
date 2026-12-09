; LeetCode 3813. Vowel-Consonant Score
; int vowelConsonantScore(char *s)
; 统计元音数 v 与辅音数 c（跳过空格和数字），返回 c > 0 ? v / c : 0。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global vowelConsonantScore
vowelConsonantScore:
    xor     r8d, r8d                ; v
    xor     r9d, r9d                ; c
.loop:
    movzx   eax, byte [rdi]
    test    eax, eax
    jz      .fin
    cmp     eax, 97
    jl      .next
    cmp     eax, 122
    jg      .next
    cmp     eax, 97
    je      .isv
    cmp     eax, 101
    je      .isv
    cmp     eax, 105
    je      .isv
    cmp     eax, 111
    je      .isv
    cmp     eax, 117
    je      .isv
    inc     r9d
    jmp     .next
.isv:
    inc     r8d
.next:
    inc     rdi
    jmp     .loop
.fin:
    test    r9d, r9d
    jz      .zero
    mov     eax, r8d
    xor     edx, edx
    div     r9d
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits