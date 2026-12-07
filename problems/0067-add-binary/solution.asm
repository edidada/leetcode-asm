; LeetCode 67. Add Binary
; char *addBinary(char *a, char *b)
; 低位对齐逐位相加，倒着写入静态缓冲区。
;
; System V AMD64 ABI

default rel

section .bss
ab_buf:
    resb 20001

section .text
global addBinary
addBinary:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    xor     r14d, r14d
.la:
    cmp     byte [r12 + r14], 0
    je      .la_done
    inc     r14d
    jmp     .la
.la_done:
    xor     r15d, r15d
.lb:
    cmp     byte [r13 + r15], 0
    je      .lb_done
    inc     r15d
    jmp     .lb
.lb_done:
    dec     r14d
    dec     r15d
    lea     r9, [rel ab_buf]
    add     r9, 20000
    xor     r10d, r10d
.loop:
    mov     eax, r10d
    cmp     r14d, 0
    jl      .no_a
    movzx   ecx, byte [r12 + r14]
    sub     ecx, 48
    add     eax, ecx
.no_a:
    cmp     r15d, 0
    jl      .no_b
    movzx   ecx, byte [r13 + r15]
    sub     ecx, 48
    add     eax, ecx
.no_b:
    test    eax, eax
    jnz     .emit
    cmp     r14d, 0
    jge     .emit
    cmp     r15d, 0
    jge     .emit
    jmp     .done
.emit:
    xor     edx, edx
    mov     ecx, 2
    div     ecx
    mov     r10d, eax
    add     dl, 48
    dec     r9
    mov     byte [r9], dl
    dec     r14d
    dec     r15d
    jmp     .loop
.done:
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
