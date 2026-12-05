; LeetCode 1768. Merge Strings Alternately
; char *mergeAlternately(char *word1, char *word2)
; 交替取两个字符串的字符放入静态缓冲区，再把较长字符串的剩余部分追加到末尾。
;
; System V AMD64 ABI: rdi = word1, rsi = word2, 返回值 rax = 结果缓冲区

default rel

section .bss
merge_buffer:
    resb 256

section .text
global mergeAlternately
mergeAlternately:
    lea     r8, [rel merge_buffer]
    xor     ecx, ecx                ; 输出下标

.loop:
    mov     al, byte [rdi]
    test    al, al
    jz      .copy_word2
    mov     dl, byte [rsi]
    test    dl, dl
    jz      .copy_word1
    mov     byte [r8 + rcx], al
    mov     byte [r8 + rcx + 1], dl
    add     ecx, 2
    inc     rdi
    inc     rsi
    jmp     .loop

.copy_word1:
    mov     al, byte [rdi]
    test    al, al
    jz      .done
    mov     byte [r8 + rcx], al
    inc     rdi
    inc     ecx
    jmp     .copy_word1

.copy_word2:
    mov     al, byte [rsi]
    test    al, al
    jz      .done
    mov     byte [r8 + rcx], al
    inc     rsi
    inc     ecx
    jmp     .copy_word2

.done:
    mov     byte [r8 + rcx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
