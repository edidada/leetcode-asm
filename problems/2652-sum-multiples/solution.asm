; LeetCode 2652. Sum Multiples
; int sumOfMultiples(int n)
; 累加 [1, n] 中能被 3、5 或 7 整除的数。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global sumOfMultiples
sumOfMultiples:
    xor     r9d, r9d                ; sum = 0
    mov     ecx, 1
.loop:
    cmp     ecx, edi
    jg      .done

    mov     eax, ecx
    xor     edx, edx
    mov     r8d, 3
    div     r8d
    test    edx, edx
    jz      .add

    mov     eax, ecx
    xor     edx, edx
    mov     r8d, 5
    div     r8d
    test    edx, edx
    jz      .add

    mov     eax, ecx
    xor     edx, edx
    mov     r8d, 7
    div     r8d
    test    edx, edx
    jnz     .next

.add:
    add     r9d, ecx
.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
