; LeetCode 326. Power of Three
; bool isPowerOfThree(int n)
; 不断除以 3，最后判断是否等于 1。
;
; System V AMD64 ABI: edi = n, 返回值 al

default rel

section .text
global isPowerOfThree
isPowerOfThree:
    test    edi, edi
    jle     .false

.loop:
    cmp     edi, 1
    je      .true
    mov     eax, edi
    xor     edx, edx
    mov     ecx, 3
    div     ecx
    test    edx, edx
    jnz     .false
    mov     edi, eax
    jmp     .loop

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
