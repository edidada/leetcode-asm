; LeetCode 3754. Concatenate Non-Zero Digits and Multiply by Sum I
; long long sumAndMultiply(int n)
; 拆位后从高位到低位跳过 0 重新拼出 x，同时累加数位和，最后返回 x * sum。
;
; System V AMD64 ABI: edi = n

default rel

section .bss
align 4
ndigits:    resd 12

section .text
global sumAndMultiply
sumAndMultiply:
    lea     r11, [rel ndigits]
    mov     eax, edi
    xor     ecx, ecx
.ext:
    xor     edx, edx
    mov     r8d, 10
    div     r8d
    mov     dword [r11 + rcx*4], edx
    inc     ecx
    test    eax, eax
    jnz     .ext

    xor     r8, r8                  ; x
    xor     r9, r9                  ; sum
    mov     edx, ecx
    dec     edx
.build:
    js      .done
    mov     eax, dword [r11 + rdx*4]
    test    eax, eax
    jz      .next
    imul    r8, r8, 10
    add     r8, rax
    add     r9, rax
.next:
    dec     edx
    jmp     .build
.done:
    mov     rax, r8
    imul    rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
