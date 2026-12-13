; LeetCode 500. Keyboard Row
; char **findWords(char **words, int wordsSize, int *returnSize)
;
; 用 26 字母的键盘行号表判断每个单词是否全部落在同一行。

default rel

section .rodata
row500: db "23321222122233111121131313"

section .bss
out500: resq 1000

section .text

global findWords
findWords:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    xor     r15d, r15d
    xor     ebx, ebx
.w:
    cmp     ebx, r13d
    jge     .done
    mov     rdi, [r12 + rbx*8]
    movzx   eax, byte [rdi]
    or      al, 32
    sub     eax, 97
    lea     rcx, [row500]
    movzx   r10d, byte [rcx + rax]
    mov     ecx, 1
.c:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .add
    mov     edx, eax
    or      dl, 32
    movzx   edx, dl
    sub     edx, 97
    lea     r8, [row500]
    movzx   eax, byte [r8 + rdx]
    cmp     eax, r10d
    jne     .next
    inc     ecx
    jmp     .c
.add:
    lea     rax, [out500]
    mov     rdx, [r12 + rbx*8]
    mov     [rax + r15*8], rdx
    inc     r15d
.next:
    inc     ebx
    jmp     .w
.done:
    mov     [r14], r15d
    lea     rax, [out500]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
