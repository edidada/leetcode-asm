; LeetCode 168. Excel Sheet Column Title
; char *convertToTitle(int columnNumber)
; 反复执行 n-1 的 26 取模与除法得到字母，再反转结果写入静态缓冲区。
;
; System V AMD64 ABI

default rel

section .bss
ct_tmp:
    resb 16
ct_buf:
    resb 16

section .text
global convertToTitle
convertToTitle:
    lea     r8, [rel ct_tmp]
    xor     ecx, ecx
    mov     eax, edi
    test    eax, eax
    jle     .rev_setup
.loop:
    cmp     eax, 0
    jle     .rev_setup
    dec     eax
    xor     edx, edx
    mov     r9d, 26
    div     r9d
    add     edx, 65
    mov     byte [r8 + rcx], dl
    inc     ecx
    jmp     .loop
.rev_setup:
    lea     r9, [rel ct_buf]
    xor     edx, edx
.rev:
    cmp     edx, ecx
    jge     .term
    mov     esi, ecx
    dec     esi
    sub     esi, edx
    mov     al, byte [r8 + rsi]
    mov     byte [r9 + rdx], al
    inc     edx
    jmp     .rev
.term:
    mov     byte [r9 + rdx], 0
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
