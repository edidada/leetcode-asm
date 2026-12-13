; LeetCode 537. Complex Number Multiplication
; char *complexNumberMultiply(char *num1, char *num2)
; 解析出 (a+bi) 与 (c+di)，按公式计算后拼回字符串。
;
; System V AMD64 ABI: rdi = num1, rsi = num2, 返回值 rax

default rel

section .text
global complexNumberMultiply
complexNumberMultiply:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    mov     rdi, r12
    call    parse537
    mov     r14d, eax               ; a
    inc     rdi
    call    parse537
    mov     r15d, eax               ; b
    mov     rdi, r13
    call    parse537
    mov     ebx, eax                ; c
    inc     rdi
    call    parse537
    mov     ebp, eax                ; d
    mov     r8d, r14d
    imul    r8d, ebx
    mov     eax, r15d
    imul    eax, ebp
    sub     r8d, eax                ; real
    mov     r9d, r14d
    imul    r9d, ebp
    mov     eax, r15d
    imul    eax, ebx
    add     r9d, eax                ; imag
    lea     r10, [rel buf537]
    mov     r11, r10
    mov     eax, r8d
    mov     rdi, r11
    call    itoa537
    mov     r11, rdi
    mov     byte [r11], 43
    inc     r11
    mov     eax, r9d
    mov     rdi, r11
    call    itoa537
    mov     r11, rdi
    mov     byte [r11], 105
    inc     r11
    mov     byte [r11], 0
    mov     rax, r10
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

parse537:
    xor     eax, eax
    mov     ecx, 1
    cmp     byte [rdi], 45
    jne     .digits
    mov     ecx, -1
    inc     rdi
.digits:
    movzx   edx, byte [rdi]
    cmp     dl, 48
    jb      .done
    cmp     dl, 57
    ja      .done
    imul    eax, eax, 10
    sub     edx, 48
    add     eax, edx
    inc     rdi
    jmp     .digits
.done:
    imul    eax, ecx
    ret

; eax = 值, rdi = 缓冲区, 返回 rdi 指向结尾
itoa537:
    test    eax, eax
    jge     .pos
    mov     byte [rdi], 45
    inc     rdi
    neg     eax
.pos:
    lea     rsi, [rel tmp537 + 16]
    mov     byte [rsi], 0
    mov     ecx, 10
.conv:
    xor     edx, edx
    div     ecx
    add     dl, 48
    dec     rsi
    mov     [rsi], dl
    test    eax, eax
    jnz     .conv
.copy:
    mov     al, [rsi]
    test    al, al
    jz      .cd
    mov     [rdi], al
    inc     rdi
    inc     rsi
    jmp     .copy
.cd:
    ret

section .bss
buf537: resb 128
tmp537: resb 32

section .note.GNU-stack noalloc noexec nowrite progbits