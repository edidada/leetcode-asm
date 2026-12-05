; LeetCode 263. Ugly Number
; bool isUgly(int n)
; 不断除以 2、3、5，最后判断是否等于 1。
;
; System V AMD64 ABI: edi = n, 返回值 al

default rel

section .text
global isUgly
isUgly:
    test    edi, edi
    jle     .false

.again:
    mov     eax, edi
    test    eax, 1
    jnz     .try3
    shr     edi, 1
    jmp     .again

.try3:
    mov     eax, edi
    xor     edx, edx
    mov     ecx, 3
    div     ecx
    test    edx, edx
    jnz     .try5
    mov     edi, eax
    jmp     .again

.try5:
    mov     eax, edi
    xor     edx, edx
    mov     ecx, 5
    div     ecx
    test    edx, edx
    jnz     .check
    mov     edi, eax
    jmp     .again

.check:
    cmp     edi, 1
    sete    al
    movzx   eax, al
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
