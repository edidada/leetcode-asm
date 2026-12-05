; LeetCode 1961. Check If String Is a Prefix of Array
; bool isPrefixString(char *s, char **words, int wordsSize)
; 按顺序拼接 words，同时与 s 比较；s 必须在某个单词结束处恰好结束。
;
; System V AMD64 ABI: rdi = s, rsi = words, edx = wordsSize, 返回值 eax

default rel

section .text
global isPrefixString
isPrefixString:
    xor     ecx, ecx                ; word index = 0

.word_loop:
    cmp     ecx, edx
    jge     .after_words
    cmp     byte [rdi], 0
    je      .true                   ; s 在单词边界结束
    mov     r8, qword [rsi + rcx*8]

.char_loop:
    mov     al, byte [r8]
    test    al, al
    jz      .word_done
    cmp     byte [rdi], 0
    je      .false                  ; s 在单词中间结束
    cmp     al, byte [rdi]
    jne     .false
    inc     r8
    inc     rdi
    jmp     .char_loop

.word_done:
    cmp     byte [rdi], 0
    je      .true
    inc     ecx
    jmp     .word_loop

.after_words:
    cmp     byte [rdi], 0
    sete    al
    movzx   eax, al
    ret

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
