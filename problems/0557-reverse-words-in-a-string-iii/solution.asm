; LeetCode 557. Reverse Words in a String III
; char *reverseWords(char *s)
;
; 原地逐词双指针翻转，单词之间保持单个空格。

default rel

section .text

global reverseWords
reverseWords:
    mov     r8, rdi
    xor     ecx, ecx
.loop:
.sp:
    cmp     byte [r8 + rcx], 32
    jne     .spd
    inc     ecx
    jmp     .sp
.spd:
    cmp     byte [r8 + rcx], 0
    je      .done
    mov     r9d, ecx
.w:
    cmp     byte [r8 + rcx], 0
    je      .wd
    cmp     byte [r8 + rcx], 32
    je      .wd
    inc     ecx
    jmp     .w
.wd:
    lea     r10d, [rcx - 1]
.rev:
    cmp     r9d, r10d
    jge     .loop
    mov     al, [r8 + r9]
    mov     dl, [r8 + r10]
    mov     [r8 + r9], dl
    mov     [r8 + r10], al
    inc     r9d
    dec     r10d
    jmp     .rev
.done:
    mov     rax, rdi
    ret
