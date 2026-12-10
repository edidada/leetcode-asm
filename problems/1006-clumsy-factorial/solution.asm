; LeetCode 1006. Clumsy Factorial
; int clumsy(int n)
;
; 直接模拟 * / + - 的循环顺序。cur 表示当前项，acc 累计已完成项的和。

section .text
global clumsy
clumsy:
    cmp     edi, 1
    jne     .g
    mov     eax, 1
    ret
.g:
    xor     r8d, r8d
    mov     eax, edi
    mov     ecx, edi
    dec     ecx
    xor     r9d, r9d
.l:
    test    ecx, ecx
    jle     .fin
    cmp     r9d, 0
    jne     .o1
    imul    eax, ecx
    jmp     .nx
.o1:
    cmp     r9d, 1
    jne     .o2
    cdq
    idiv    ecx
    jmp     .nx
.o2:
    cmp     r9d, 2
    jne     .o3
    add     r8d, eax
    mov     eax, ecx
    jmp     .nx
.o3:
    add     r8d, eax
    mov     eax, ecx
    neg     eax
.nx:
    inc     r9d
    and     r9d, 3
    dec     ecx
    jmp     .l
.fin:
    add     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits