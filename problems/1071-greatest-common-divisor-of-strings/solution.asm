; LeetCode 1071. Greatest Common Divisor of Strings
; char *gcdOfStrings(char *str1, char *str2)
; 若 str1+str2 与 str2+str1 不相等则无解；否则答案是 str1 长度为两串长度 gcd 的前缀。
;
; System V AMD64 ABI

default rel

section .bss
gcd_str_buf:
    resb 1002

section .text
global gcdOfStrings
gcdOfStrings:
    xor     eax, eax
.la:
    cmp     byte [rdi + rax], 0
    je      .la_done
    inc     eax
    jmp     .la
.la_done:
    mov     r8d, eax
    xor     eax, eax
.lb:
    cmp     byte [rsi + rax], 0
    je      .lb_done
    inc     eax
    jmp     .lb
.lb_done:
    mov     r9d, eax
    mov     r10d, r8d
    add     r10d, r9d
    xor     ecx, ecx
.cmp:
    cmp     ecx, r10d
    jge     .gcd_setup
    cmp     ecx, r8d
    jl      .a_in
    mov     edx, ecx
    sub     edx, r8d
    mov     al, byte [rsi + rdx]
    jmp     .ca_done
.a_in:
    mov     al, byte [rdi + rcx]
.ca_done:
    cmp     ecx, r9d
    jl      .b_in
    mov     edx, ecx
    sub     edx, r9d
    mov     r11b, byte [rdi + rdx]
    jmp     .cb_done
.b_in:
    mov     r11b, byte [rsi + rcx]
.cb_done:
    cmp     al, r11b
    jne     .empty
    inc     ecx
    jmp     .cmp
.gcd_setup:
    mov     eax, r8d
    mov     ecx, r9d
.euclid:
    test    ecx, ecx
    jz      .copy
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ecx, edx
    jmp     .euclid
.copy:
    mov     r10d, eax
    lea     r8, [rel gcd_str_buf]
    xor     ecx, ecx
.cp:
    cmp     ecx, r10d
    jge     .term
    mov     al, byte [rdi + rcx]
    mov     byte [r8 + rcx], al
    inc     ecx
    jmp     .cp
.term:
    mov     byte [r8 + rcx], 0
    mov     rax, r8
    ret
.empty:
    lea     r8, [rel gcd_str_buf]
    mov     byte [r8], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
