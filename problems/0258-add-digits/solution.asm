; LeetCode 258. Add Digits
; int addDigits(int num)
; 数根公式：num == 0 ? 0 : 1 + (num - 1) % 9。
;
; System V AMD64 ABI: edi = num, 返回值 eax

default rel

section .text
global addDigits
addDigits:
    test    edi, edi
    jz      .zero
    lea     eax, [rdi - 1]
    xor     edx, edx
    mov     ecx, 9
    div     ecx
    lea     eax, [rdx + 1]
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
