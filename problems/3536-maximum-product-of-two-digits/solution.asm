; LeetCode 3536. Maximum Product of Two Digits
; int maxProductDigits(int n)
; 逐位取出数字，维护最大的两个数字，返回它们的乘积。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global maxProductDigits
maxProductDigits:
    mov     eax, edi
    xor     r8d, r8d                ; largest digit
    xor     r9d, r9d                ; second largest digit

.loop:
    test    eax, eax
    jz      .done
    xor     edx, edx
    mov     ecx, 10
    div     ecx                     ; edx = digit = n % 10
    cmp     edx, r8d
    jle     .check_second
    mov     r9d, r8d
    mov     r8d, edx
    jmp     .next
.check_second:
    cmp     edx, r9d
    jle     .next
    mov     r9d, edx
.next:
    jmp     .loop

.done:
    mov     eax, r8d
    imul    eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
