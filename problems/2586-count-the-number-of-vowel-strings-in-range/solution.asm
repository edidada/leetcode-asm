; LeetCode 2586. Count the Number of Vowel Strings in Range
; int vowelStrings(char **words, int wordsSize, int left, int right)
; 检查区间 [left, right] 内每个单词的首字符和尾字符是否都是元音。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, edx = left, ecx = right

default rel

section .rodata
vowel_table:
    db 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0
    db 0, 0, 0, 0, 1, 0, 0, 0, 0, 0

section .text
global vowelStrings
vowelStrings:
    xor     r9d, r9d                ; count = 0
    mov     r8d, edx                ; i = left
.loop:
    cmp     r8d, ecx
    jg      .done
    mov     r11, qword [rdi + r8*8] ; word 指针

    mov     al, byte [r11]
    call    is_vowel
    test    eax, eax
    jz      .next

    ; 找到字符串结尾
    mov     r10, r11
.find_end:
    cmp     byte [r10], 0
    je      .at_end
    inc     r10
    jmp     .find_end
.at_end:
    mov     al, byte [r10 - 1]
    call    is_vowel
    test    eax, eax
    jz      .next
    inc     r9d

.next:
    inc     r8d
    jmp     .loop

.done:
    mov     eax, r9d
    ret

; 输入 al = 字符，输出 eax = 1/0（只处理小写字母）
is_vowel:
    movzx   eax, al
    sub     eax, 'a'
    cmp     eax, 25
    ja      .no
    lea     r10, [rel vowel_table]
    movzx   eax, byte [r10 + rax]
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
