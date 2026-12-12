; LeetCode 3908. Valid Digit Number
; bool validDigit(int n, int x)
; 要求：十进制里至少出现一次 x，且首位不是 x。
;
; System V AMD64 ABI: edi = n, esi = x

default rel

section .text
global validDigit
validDigit:
    xor     r8d, r8d                ; 是否包含 x
    xor     r9d, r9d                ; 首位数字
    mov     eax, edi
    mov     r10d, 10
.loop:
    xor     edx, edx
    div     r10d
    mov     r9d, edx                ; 最后剩下的就是最高位
    cmp     edx, esi
    jne     .skip
    mov     r8d, 1
.skip:
    test    eax, eax
    jnz     .loop
    test    r8d, r8d
    jz      .no
    cmp     r9d, esi
    je      .no
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits