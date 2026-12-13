; LeetCode 738. Monotone Increasing Digits
; int monotoneIncreasingDigits(int n)
;
; 十进制各位从低位向高位存；发现高位比低位大就把高位减一再把更低位全部置 9。

default rel

section .bss
buf738: resb 16

section .text

global monotoneIncreasingDigits
monotoneIncreasingDigits:
    mov     eax, edi
    lea     r8, [buf738]
    xor     ecx, ecx
.d:
    xor     edx, edx
    mov     r9d, 10
    div     r9d
    mov     [r8 + rcx], dl
    inc     ecx
    test    eax, eax
    jnz     .d
    mov     r10d, ecx
    xor     r9d, r9d
    mov     r11d, 1
.scan:
    cmp     r11d, r10d
    jge     .scand
    movzx   eax, byte [r8 + r11]
    movzx   edx, byte [r8 + r11 - 1]
    cmp     eax, edx
    jle     .sn
    dec     eax
    mov     [r8 + r11], al
    mov     r9d, r11d
.sn:
    inc     r11d
    jmp     .scan
.scand:
    test    r9d, r9d
    jz      .build
    xor     ecx, ecx
.f9:
    cmp     ecx, r9d
    jge     .build
    mov     byte [r8 + rcx], 9
    inc     ecx
    jmp     .f9
.build:
    xor     eax, eax
    mov     ecx, r10d
.b:
    test    ecx, ecx
    jz      .bd
    dec     ecx
    imul    eax, eax, 10
    movzx   edx, byte [r8 + rcx]
    add     eax, edx
    jmp     .b
.bd:
    ret
