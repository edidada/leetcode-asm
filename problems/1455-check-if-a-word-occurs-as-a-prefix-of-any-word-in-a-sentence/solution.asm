; LeetCode 1455. Check If a Word Occurs As a Prefix of Any Word in a Sentence
; int isPrefixOfWord(char *sentence, char *searchWord)
; 按空格拆分句子，逐词检查 searchWord 是否为前缀，返回第一个匹配的 1-based 下标。
;
; System V AMD64 ABI: rdi = sentence, rsi = searchWord, 返回值 eax

default rel

section .text
global isPrefixOfWord
isPrefixOfWord:
    xor     r10d, r10d              ; 单词序号
.loop:
    movzx   edx, byte [rdi]
    test    dl, dl
    jz      .not_found
    cmp     dl, ' '
    jne     .word_start
    inc     rdi
    jmp     .loop
.word_start:
    inc     r10d
    mov     r8, rdi                 ; 当前单词游标
    mov     r9, rsi                 ; searchWord 游标
.compare:
    movzx   edx, byte [r9]
    test    dl, dl
    jz      .found
    movzx   ecx, byte [r8]
    cmp     cl, dl
    jne     .skip_word
    inc     r8
    inc     r9
    jmp     .compare
.skip_word:
    movzx   edx, byte [rdi]
    test    dl, dl
    jz      .not_found
    cmp     dl, ' '
    je      .loop
    inc     rdi
    jmp     .skip_word
.found:
    mov     eax, r10d
    ret
.not_found:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
