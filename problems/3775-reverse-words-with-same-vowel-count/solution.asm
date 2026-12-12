; LeetCode 3775. Reverse Words With Same Vowel Count
; char *reverseWords(char *s)
; 统计第一个单词的元音数，后续单词元音数相同就原地反转。
;
; System V AMD64 ABI: rdi = s

default rel

section .bss
words_buf:  resb 100005

section .text
; edi = 字符，返回 eax = 1 表示元音
is_vowel:
    xor     eax, eax
    cmp     edi, 97
    je      .yes
    cmp     edi, 101
    je      .yes
    cmp     edi, 105
    je      .yes
    cmp     edi, 111
    je      .yes
    cmp     edi, 117
    je      .yes
    ret
.yes:
    mov     eax, 1
    ret

global reverseWords
reverseWords:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    lea     rbx, [rel words_buf]
    xor     ecx, ecx
.copy:
    mov     al, byte [rdi + rcx]
    mov     byte [rbx + rcx], al
    test    al, al
    jz      .copied
    inc     ecx
    jmp     .copy
.copied:

    xor     r12d, r12d              ; 首词元音数
    xor     ecx, ecx
.first:
    movzx   eax, byte [rbx + rcx]
    test    eax, eax
    jz      .fin
    cmp     eax, 32
    je      .skip_space
    mov     edi, eax
    call    is_vowel
    add     r12d, eax
    inc     ecx
    jmp     .first

.skip_space:
    inc     ecx
.next_word:
    cmp     byte [rbx + rcx], 0
    je      .fin
    mov     r13d, ecx               ; 单词起点
    xor     r14d, r14d              ; 该词元音数
.cnt:
    movzx   eax, byte [rbx + rcx]
    test    eax, eax
    jz      .word_end
    cmp     eax, 32
    je      .word_end
    mov     edi, eax
    call    is_vowel
    add     r14d, eax
    inc     ecx
    jmp     .cnt
.word_end:
    cmp     r14d, r12d
    jne     .after
    mov     edx, r13d
    mov     esi, ecx
    dec     esi
.rev:
    cmp     edx, esi
    jge     .after
    movsxd  rdx, edx
    movsxd  rsi, esi
    mov     r8b, byte [rbx + rdx]
    mov     r9b, byte [rbx + rsi]
    mov     byte [rbx + rdx], r9b
    mov     byte [rbx + rsi], r8b
    inc     edx
    dec     esi
    jmp     .rev
.after:
    cmp     byte [rbx + rcx], 0
    je      .fin
    inc     ecx
    jmp     .next_word

.fin:
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits