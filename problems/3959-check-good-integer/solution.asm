; LeetCode 3959. Check Good Integer
; bool checkGoodInteger(int n)
; 逐位累加「平方 - 自身」，最后判断总和是否不小于 50。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global checkGoodInteger
checkGoodInteger:
    mov     eax, edi
    xor     r8d, r8d                ; 差值累加
    mov     r9d, 10
.loop:
    xor     edx, edx
    div     r9d
    mov     ecx, edx
    imul    ecx, edx
    sub     ecx, edx
    add     r8d, ecx
    test    eax, eax
    jnz     .loop
    xor     eax, eax
    cmp     r8d, 50
    setge   al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits