; LeetCode 415. Add Strings
; char *addStrings(char *num1, char *num2)
; 从末尾逐位相加到静态缓冲区，最后反转。
;
; System V AMD64 ABI: rdi = num1, rsi = num2, 返回值 rax

default rel

section .bss
add_strings_buffer:
    resb 10002

section .text
global addStrings
addStrings:
    push    rbx
    push    r12
    push    r13
    push    r14

    lea     r9, [rel add_strings_buffer]
    xor     r10d, r10d
.len1:
    cmp     byte [rdi + r10], 0
    je      .len2_start
    inc     r10d
    jmp     .len1
.len2_start:
    xor     r11d, r11d
.len2:
    cmp     byte [rsi + r11], 0
    je      .init
    inc     r11d
    jmp     .len2

.init:
    lea     r13d, [r10 - 1]         ; i
    lea     r14d, [r11 - 1]         ; j
    xor     ecx, ecx                ; output index
    xor     r8d, r8d                ; carry

.loop:
    test    r13d, r13d
    js      .no1
    movzx   ebx, byte [rdi + r13]
    sub     ebx, '0'
    add     r8d, ebx
.no1:
    test    r14d, r14d
    js      .no2
    movzx   ebx, byte [rsi + r14]
    sub     ebx, '0'
    add     r8d, ebx
.no2:
    mov     eax, r8d
    xor     edx, edx
    mov     ebx, 10
    div     ebx
    mov     r8d, eax                ; new carry
    add     dl, '0'
    mov     byte [r9 + rcx], dl
    inc     ecx
    dec     r13d
    dec     r14d
    test    r13d, r13d
    jns     .loop
    test    r14d, r14d
    jns     .loop
    test    r8d, r8d
    jnz     .loop

    xor     eax, eax                ; reverse
    lea     edx, [rcx - 1]
.rev:
    cmp     eax, edx
    jge     .finish
    mov     bl, byte [r9 + rax]
    mov     r8b, byte [r9 + rdx]
    mov     byte [r9 + rax], r8b
    mov     byte [r9 + rdx], bl
    inc     eax
    dec     edx
    jmp     .rev

.finish:
    mov     byte [r9 + rcx], 0
    mov     rax, r9
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
