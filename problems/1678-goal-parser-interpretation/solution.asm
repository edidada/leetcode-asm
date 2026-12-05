; LeetCode 1678. Goal Parser Interpretation
; char *interpret(char *command)
; 逐字符解析：G -> G；() -> o； (al) -> al。结果写入静态缓冲区。
;
; System V AMD64 ABI: rdi = command, 返回值 rax

default rel

section .bss
interpret_buffer:
    resb 128

section .text
global interpret
interpret:
    lea     r8, [rel interpret_buffer]
    xor     r9d, r9d                ; input index
    xor     r10d, r10d              ; output index

.loop:
    mov     al, byte [rdi + r9]
    test    al, al
    jz      .done
    cmp     al, 'G'
    jne     .paren
    mov     byte [r8 + r10], al
    inc     r9d
    inc     r10d
    jmp     .loop

.paren:
    ; 当前字符是 '('，检查下一个字符
    mov     al, byte [rdi + r9 + 1]
    cmp     al, ')'
    jne     .al
    mov     byte [r8 + r10], 'o'
    add     r9d, 2
    inc     r10d
    jmp     .loop

.al:
    mov     byte [r8 + r10], 'a'
    mov     byte [r8 + r10 + 1], 'l'
    add     r9d, 4
    add     r10d, 2
    jmp     .loop

.done:
    mov     byte [r8 + r10], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
