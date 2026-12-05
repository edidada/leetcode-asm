; LeetCode 2942. Find Words Containing Character
; int *findWordsContaining(char **words, int wordsSize, char x, int *returnSize)
; 逐个单词扫描，若包含字符 x 就把单词下标写入静态结果数组。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, dl = x, rcx = returnSize

default rel

section .bss
align 4
containing_result:
    resd 1000

section .text
global findWordsContaining
findWordsContaining:
    mov     r11, rcx                ; returnSize
    lea     r8, [rel containing_result]
    xor     r9d, r9d                ; count
    xor     eax, eax                ; word index

.word_loop:
    cmp     eax, esi
    jge     .done
    mov     r10, [rdi + rax*8]      ; words[i]

.scan:
    movzx   ecx, byte [r10]
    test    cl, cl
    jz      .next_word
    cmp     cl, dl
    je      .found
    inc     r10
    jmp     .scan

.found:
    mov     dword [r8 + r9*4], eax
    inc     r9d

.next_word:
    inc     eax
    jmp     .word_loop

.done:
    mov     dword [r11], r9d
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
