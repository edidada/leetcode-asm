; LeetCode 400. Nth Digit
; int findNthDigit(int n)
; 先定位目标落在几位数的区间，再算出具体数字与数位，最后取出该位数字。
;
; System V AMD64 ABI

default rel

section .text
global findNthDigit
findNthDigit:
    movsxd  rax, edi
    mov     r8d, 1
    mov     r9, 9
    mov     r10, 1
.loop:
    mov     r11, r9
    imul    r11, r8
    cmp     rax, r11
    jle     .found
    sub     rax, r11
    inc     r8d
    imul    r9, r9, 10
    imul    r10, r10, 10
    jmp     .loop
.found:
    mov     r11, rax
    dec     r11
    mov     rax, r11
    xor     edx, edx
    movsxd  rcx, r8d
    div     rcx
    mov     r11, rax
    add     r11, r10
    mov     r9, rdx
    mov     rax, 1
    mov     ecx, r8d
    dec     ecx
    sub     ecx, r9d
.pow:
    test    ecx, ecx
    jz      .extract
    imul    rax, rax, 10
    dec     ecx
    jmp     .pow
.extract:
    mov     rcx, rax
    mov     rax, r11
    xor     edx, edx
    div     rcx
    xor     edx, edx
    mov     ecx, 10
    div     rcx
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
