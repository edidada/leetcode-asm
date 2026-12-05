; LeetCode 242. Valid Anagram
; bool isAnagram(char *s, char *t)
; 统计 s 中每个字母的次数，再用 t 抵消，最后检查计数是否全为 0。
;
; System V AMD64 ABI: rdi = s, rsi = t, 返回值 al

default rel

section .bss
align 4
anagram_counts:
    resd 26

section .text
global isAnagram
isAnagram:
    lea     r8, [rel anagram_counts]

    xor     ecx, ecx
.zero:
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    cmp     ecx, 26
    jl      .zero

    xor     ecx, ecx
.count_s:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .start_t
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count_s

.start_t:
    mov     r9d, ecx                ; length of s
    xor     ecx, ecx
.count_t:
    movzx   eax, byte [rsi + rcx]
    test    al, al
    jz      .check_length
    sub     eax, 'a'
    dec     dword [r8 + rax*4]
    inc     ecx
    jmp     .count_t

.check_length:
    cmp     ecx, r9d                ; t 与 s 长度必须相同
    jne     .false

    xor     ecx, ecx
.verify:
    cmp     dword [r8 + rcx*4], 0
    jne     .false
    inc     ecx
    cmp     ecx, 26
    jl      .verify

    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
