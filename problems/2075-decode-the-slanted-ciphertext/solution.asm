; LeetCode 2075. Decode the Slanted Ciphertext
; char *decodeCiphertext(char *encodedText, int rows)
; 把 encodedText 按行填入 rows x cols 矩阵，然后从第一行每个起点沿右下方向
; 读对角线，最后去掉末尾空格。
;
; System V AMD64 ABI: rdi = encodedText, esi = rows

default rel

section .bss
decoded_cipher_buffer:
    resb 200005

section .text
global decodeCiphertext
decodeCiphertext:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; encodedText
    mov     r12d, esi               ; rows
    xor     r13d, r13d
.len_loop:
    cmp     byte [rbx + r13], 0
    je      .len_done
    inc     r13d
    jmp     .len_loop
.len_done:

    mov     eax, r13d
    xor     edx, edx
    div     r12d
    mov     r14d, eax               ; cols

    lea     r15, [rel decoded_cipher_buffer]
    xor     r8d, r8d                ; output length
    xor     ecx, ecx                ; start column
.col_loop:
    cmp     ecx, r14d
    jge     .trim
    xor     esi, esi                ; row
    mov     edx, ecx                ; column
.cell_loop:
    cmp     esi, r12d
    jge     .next_col
    cmp     edx, r14d
    jge     .next_col
    mov     eax, esi
    imul    eax, r14d
    add     eax, edx
    mov     r9b, byte [rbx + rax]
    mov     byte [r15 + r8], r9b
    inc     r8d
    inc     esi
    inc     edx
    jmp     .cell_loop
.next_col:
    inc     ecx
    jmp     .col_loop

.trim:
    test    r8d, r8d
    jz      .terminate
    lea     eax, [r8 - 1]
    cmp     byte [r15 + rax], ' '
    jne     .terminate
    mov     r8d, eax
    jmp     .trim
.terminate:
    mov     byte [r15 + r8], 0
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
