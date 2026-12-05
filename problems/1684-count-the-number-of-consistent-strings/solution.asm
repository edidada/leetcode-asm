; LeetCode 1684. Count the Number of Consistent Strings
; int countConsistentStrings(char *allowed, char **words, int wordsSize)
; 先建立 allowed 字母表，再检查每个单词的所有字符。
;
; System V AMD64 ABI: rdi = allowed, rsi = words, edx = wordsSize

default rel

section .bss
allowed_table:
    resb 26

section .text
global countConsistentStrings
countConsistentStrings:
    lea     r8, [rel allowed_table]
    xor     ecx, ecx
.zero:
    mov     byte [r8 + rcx], 0
    inc     ecx
    cmp     ecx, 26
    jl      .zero

.scan_allowed:
    movzx   r11d, byte [rdi]
    test    r11b, r11b
    jz      .words_start
    sub     r11d, 'a'
    mov     byte [r8 + r11], 1
    inc     rdi
    jmp     .scan_allowed

.words_start:
    xor     eax, eax                ; consistent count
    xor     ecx, ecx                ; word index

.outer:
    cmp     ecx, edx
    jge     .done
    mov     r9, qword [rsi + rcx*8]

.inner:
    movzx   r11d, byte [r9]
    test    r11b, r11b
    jz      .good
    sub     r11d, 'a'
    cmp     byte [r8 + r11], 0
    je      .bad
    inc     r9
    jmp     .inner

.good:
    inc     eax
.bad:
    inc     ecx
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
