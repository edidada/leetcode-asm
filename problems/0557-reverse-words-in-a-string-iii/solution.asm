; LeetCode 557. Reverse Words in a String III
; char *reverseWords(char *s)
; 原地逐词反转，单词之间保留一个空格。
;
; System V AMD64 ABI: rdi = s, 返回值 rax = s

default rel

section .text
global reverseWords
reverseWords:
    mov     rax, rdi
    xor     ecx, ecx                ; index

.outer:
    cmp     byte [rdi + rcx], 0
    je      .done
    cmp     byte [rdi + rcx], ' '
    jne     .word_start
    inc     ecx
    jmp     .outer

.word_start:
    mov     edx, ecx                ; word start
.find_end:
    cmp     byte [rdi + rdx], 0
    je      .reverse
    cmp     byte [rdi + rdx], ' '
    je      .reverse
    inc     edx
    jmp     .find_end

.reverse:
    lea     r8d, [rdx - 1]          ; word end (inclusive)
.rev_loop:
    cmp     ecx, r8d
    jge     .next_word
    mov     r9b, byte [rdi + rcx]
    mov     r10b, byte [rdi + r8]
    mov     byte [rdi + rcx], r10b
    mov     byte [rdi + r8], r9b
    inc     ecx
    dec     r8d
    jmp     .rev_loop

.next_word:
    mov     ecx, edx
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
