; LeetCode 1160. Find Words That Can Be Formed by Characters
; int countCharacters(char **words, int wordsSize, char *chars)
; 统计 chars 中每个字母的个数；对每个单词单独计数，
; 若单词中每个字母的数量都不超过 chars 中的数量，则累加单词长度。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = chars

default rel

section .text
global countCharacters
countCharacters:
    sub     rsp, 64
    ; [rsp]     : chars 的 26 个字母计数
    ; [rsp + 32]: 当前单词的 26 个字母计数

    xor     eax, eax
.clear_base:
    cmp     eax, 26
    jge     .build_base
    mov     byte [rsp + rax], 0
    inc     eax
    jmp     .clear_base

.build_base:
    mov     r10, rdx
.build_loop:
    movzx   eax, byte [r10]
    test    eax, eax
    jz      .words_init
    sub     eax, 'a'
    inc     byte [rsp + rax]
    inc     r10
    jmp     .build_loop

.words_init:
    xor     r8d, r8d                ; 结果
    xor     r9d, r9d                ; 单词下标

.words:
    cmp     r9d, esi
    jge     .done
    mov     r10, qword [rdi + r9*8]

    xor     eax, eax
.clear_word:
    cmp     eax, 26
    jge     .scan_init
    mov     byte [rsp + rax + 32], 0
    inc     eax
    jmp     .clear_word

.scan_init:
    xor     r11d, r11d              ; 单词长度
.scan:
    movzx   eax, byte [r10]
    test    eax, eax
    jz      .verify_init
    sub     eax, 'a'
    inc     byte [rsp + rax + 32]
    inc     r11d
    inc     r10
    jmp     .scan

.verify_init:
    xor     ecx, ecx
.verify:
    cmp     ecx, 26
    jge     .accept
    movzx   eax, byte [rsp + rcx + 32]
    movzx   edx, byte [rsp + rcx]
    cmp     eax, edx
    jg      .reject
    inc     ecx
    jmp     .verify

.accept:
    add     r8d, r11d
.reject:
    inc     r9d
    jmp     .words

.done:
    mov     eax, r8d
    add     rsp, 64
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
