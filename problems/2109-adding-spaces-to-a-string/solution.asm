; LeetCode 2109. Adding Spaces to a String
; char *addSpaces(char *s, int *spaces, int spacesSize)
; 顺序复制字符，在 spaces 指定的下标前插入一个空格。
;
; System V AMD64 ABI: rdi = s, rsi = spaces, edx = spacesSize

default rel

section .bss
spaces_buffer:
    resb 600010

section .text
global addSpaces
addSpaces:
    lea     r8, [rel spaces_buffer]
    xor     ecx, ecx                ; source index
    xor     r9d, r9d                ; spaces index
    xor     r10d, r10d              ; output index
.loop:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .done
    cmp     r9d, edx
    jge     .copy
    cmp     ecx, dword [rsi + r9*4]
    jne     .copy
    mov     byte [r8 + r10], ' '
    inc     r10d
    inc     r9d
.copy:
    mov     byte [r8 + r10], al
    inc     r10d
    inc     ecx
    jmp     .loop
.done:
    mov     byte [r8 + r10], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
