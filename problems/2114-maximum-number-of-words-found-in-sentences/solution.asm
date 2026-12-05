; LeetCode 2114. Maximum Number of Words Found in Sentences
; int mostWordsFound(char **sentences, int sentencesSize)
; 每个句子的单词数等于空格数加 1，遍历所有句子取最大值。
;
; System V AMD64 ABI: rdi = sentences, esi = sentencesSize, 返回值 eax

default rel

section .text
global mostWordsFound
mostWordsFound:
    xor     eax, eax                ; best = 0
    test    esi, esi
    jle     .done
    xor     ecx, ecx                ; i

.outer:
    mov     r8, qword [rdi + rcx*8] ; sentences[i]
    mov     edx, 1                  ; words = 1

.inner:
    mov     r9b, byte [r8]
    test    r9b, r9b
    jz      .inner_done
    cmp     r9b, ' '
    jne     .next_char
    inc     edx                     ; 遇到空格，单词数加一
.next_char:
    inc     r8
    jmp     .inner

.inner_done:
    cmp     edx, eax
    jle     .next_sentence
    mov     eax, edx                ; 更新最大值
.next_sentence:
    inc     ecx
    cmp     ecx, esi
    jl      .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
