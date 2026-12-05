; LeetCode 2042. Check if Numbers Are Ascending in a Sentence
; bool areNumbersAscending(char *s)
; 逐个 token 扫描，遇到数字就解析完整数字，并检查是否严格大于前一个数字。
;
; System V AMD64 ABI: rdi = s, 返回值 eax (0/1)

default rel

section .text
global areNumbersAscending
areNumbersAscending:
    mov     r8d, -1                 ; 前一个数字
    xor     ecx, ecx                ; 下标

.loop:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .yes
    cmp     al, ' '
    je      .space
    cmp     al, '0'
    jb      .word
    cmp     al, '9'
    ja      .word

    xor     edx, edx                ; 解析数字
.parse:
    mov     al, byte [rdi + rcx]
    cmp     al, '0'
    jb      .parsed
    cmp     al, '9'
    ja      .parsed
    imul    edx, edx, 10
    movzx   eax, al
    sub     eax, '0'
    add     edx, eax
    inc     ecx
    jmp     .parse

.parsed:
    cmp     edx, r8d
    jle     .no                     ; 必须严格递增
    mov     r8d, edx
    jmp     .loop

.space:
    inc     ecx
    jmp     .loop

.word:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .yes
    cmp     al, ' '
    je      .loop
    inc     ecx
    jmp     .word

.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
