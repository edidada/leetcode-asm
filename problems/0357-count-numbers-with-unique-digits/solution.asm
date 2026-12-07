; LeetCode 357. Count Numbers with Unique Digits
; int countNumbersWithUniqueDigits(int n)
; 逐位累加组合计数。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global countNumbersWithUniqueDigits
countNumbersWithUniqueDigits:
    mov     eax, 1              ; 0 位数
    cmp     edi, 10
    jle     .cap
    mov     edi, 10
.cap:
    cmp     edi, 0
    jle     .ret
    mov     ecx, 9              ; i 位数的个数
    mov     edx, 1              ; i
.loop:
    add     eax, ecx
    mov     r8d, 10
    sub     r8d, edx
    imul    ecx, r8d
    inc     edx
    cmp     edx, edi
    jle     .loop
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
