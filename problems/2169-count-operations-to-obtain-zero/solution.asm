; LeetCode 2169. Count Operations to Obtain Zero
; int countOperations(int num1, int num2)
; 每次用较大数减去较小数，直到其中一个变成 0，统计操作次数。
;
; System V AMD64 ABI: edi = num1, esi = num2, 返回值 eax

default rel

section .text
global countOperations
countOperations:
    xor     eax, eax                ; 操作次数
.loop:
    test    edi, edi
    jz      .done
    test    esi, esi
    jz      .done
    inc     eax
    cmp     edi, esi
    jb      .smaller
    sub     edi, esi                ; num1 >= num2
    jmp     .loop
.smaller:
    sub     esi, edi                ; num1 < num2
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
