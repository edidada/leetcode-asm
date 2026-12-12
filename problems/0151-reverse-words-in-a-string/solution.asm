; LeetCode 151. Reverse Words in a String
; char *reverseWords(char *s)
;
; 从尾部扫：跳过空格、定位单词起止、按顺序写入静态缓冲并在词间补一个空格。

default rel

section .bss
align 8
rw151: resb 100005

section .text

global reverseWords
reverseWords:
    xor     ecx, ecx
.sl:
    cmp     byte [rdi + rcx], 0
    je      .sld
    inc     ecx
    jmp     .sl
.sld:
    lea     r8, [rw151]
    xor     r9d, r9d
    mov     r10d, ecx
.outer:
    test    r10d, r10d
    jz      .fin
    dec     r10d
    cmp     byte [rdi + r10], 32
    je      .outer
    mov     r11d, r10d
.ws:
    test    r11d, r11d
    jz      .wstart
    dec     r11d
    cmp     byte [rdi + r11], 32
    jne     .ws
    inc     r11d
.wstart:
    test    r9d, r9d
    jz      .nosp
    mov     byte [r8 + r9], 32
    inc     r9d
.nosp:
    mov     eax, r11d
.cp:
    cmp     eax, r10d
    jg      .cpd
    mov     dl, [rdi + rax]
    mov     [r8 + r9], dl
    inc     r9d
    inc     eax
    jmp     .cp
.cpd:
    mov     r10d, r11d
    jmp     .outer
.fin:
    mov     byte [r8 + r9], 0
    lea     rax, [rw151]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits