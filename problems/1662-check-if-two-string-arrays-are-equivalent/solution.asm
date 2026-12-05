; LeetCode 1662. Check If Two String Arrays are Equivalent
; bool arrayStringsAreEqual(char **word1, int word1Size,
;                           char **word2, int word2Size)
; 把两个字符串数组分别拼接到静态缓冲区，再逐字节比较。
;
; System V AMD64 ABI: rdi = word1, esi = word1Size, rdx = word2, ecx = word2Size

default rel

section .bss
word1_buffer:
    resb 1024
word2_buffer:
    resb 1024

section .text
global arrayStringsAreEqual
arrayStringsAreEqual:
    lea     r8, [rel word1_buffer]
    xor     r9d, r9d                ; output length
    xor     r10d, r10d              ; word index

.outer1:
    cmp     r10d, esi
    jge     .done1
    mov     r11, qword [rdi + r10*8]
.inner1:
    mov     al, byte [r11]
    test    al, al
    jz      .next1
    mov     byte [r8 + r9], al
    inc     r9
    inc     r11
    jmp     .inner1
.next1:
    inc     r10d
    jmp     .outer1
.done1:
    mov     byte [r8 + r9], 0

    lea     r8, [rel word2_buffer]
    xor     r9d, r9d
    xor     r10d, r10d

.outer2:
    cmp     r10d, ecx
    jge     .done2
    mov     r11, qword [rdx + r10*8]
.inner2:
    mov     al, byte [r11]
    test    al, al
    jz      .next2
    mov     byte [r8 + r9], al
    inc     r9
    inc     r11
    jmp     .inner2
.next2:
    inc     r10d
    jmp     .outer2
.done2:
    mov     byte [r8 + r9], 0

    lea     r8, [rel word1_buffer]
    lea     r9, [rel word2_buffer]
.compare:
    mov     al, byte [r8]
    cmp     al, byte [r9]
    jne     .false
    test    al, al
    jz      .true
    inc     r8
    inc     r9
    jmp     .compare

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
