; LeetCode 1957. Delete Characters to Make Fancy String
; char *makeFancyString(char *s)
; 逐字符拷贝到静态缓冲区，若当前字符与已写入的最后两个字符相同则跳过。
;
; System V AMD64 ABI: rdi = s, 返回值 rax

default rel

section .bss
fancy_buffer:
    resb 100005

section .text
global makeFancyString
makeFancyString:
    lea     r8, [rel fancy_buffer]
    xor     ecx, ecx                ; 输出长度

.loop:
    mov     al, byte [rdi]
    test    al, al
    jz      .done
    cmp     ecx, 2
    jb      .copy
    cmp     byte [r8 + rcx - 1], al
    jne     .copy
    cmp     byte [r8 + rcx - 2], al
    je      .skip

.copy:
    mov     byte [r8 + rcx], al
    inc     ecx
.skip:
    inc     rdi
    jmp     .loop

.done:
    mov     byte [r8 + rcx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
