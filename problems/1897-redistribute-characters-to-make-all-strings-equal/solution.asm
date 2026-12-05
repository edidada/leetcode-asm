; LeetCode 1897. Redistribute Characters to Make All Strings Equal
; bool makeEqual(char **words, int wordsSize)
; 统计所有字符串中每个字母的总出现次数；每个字母的次数必须能被 wordsSize 整除。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 eax = 0/1

default rel

section .bss
align 4
char_counts:
    resd 26

section .text
global makeEqual
makeEqual:
    lea     r8, [rel char_counts]

    xor     eax, eax
.zero:
    cmp     eax, 26
    jge     .scan
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .zero

.scan:
    xor     r9d, r9d                ; 单词下标
.word_loop:
    cmp     r9d, esi
    jge     .check
    mov     r10, qword [rdi + r9*8]
.char_loop:
    movzx   eax, byte [r10]
    test    eax, eax
    jz      .next_word
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     r10
    jmp     .char_loop

.next_word:
    inc     r9d
    jmp     .word_loop

.check:
    xor     r9d, r9d
.check_loop:
    cmp     r9d, 26
    jge     .true
    mov     eax, dword [r8 + r9*4]
    xor     edx, edx
    div     esi                     ; edx = count % wordsSize
    test    edx, edx
    jnz     .false
    inc     r9d
    jmp     .check_loop

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
