; LeetCode 1281. Subtract the Product and Sum of Digits of an Integer
; int subtractProductAndSum(int n)
; 逐位分解，累计各位数字的乘积与和，最后相减。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global subtractProductAndSum
subtractProductAndSum:
    mov     eax, edi                ; 当前数字
    mov     ecx, 1                  ; product = 1
    xor     r9d, r9d                ; sum = 0
.loop:
    test    eax, eax
    jz      .done
    xor     edx, edx
    mov     r8d, 10
    div     r8d                     ; eax = n/10, edx = digit
    imul    ecx, edx
    add     r9d, edx
    jmp     .loop
.done:
    mov     eax, ecx
    sub     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
