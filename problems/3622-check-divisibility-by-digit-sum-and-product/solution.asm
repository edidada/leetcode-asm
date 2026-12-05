; LeetCode 3622. Check Divisibility by Digit Sum and Product
; bool checkDivisibility(int n)
; 求 n 的各位数字之和与各位数字之积，判断 n 能否被二者之和整除。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global checkDivisibility
checkDivisibility:
    mov     eax, edi
    mov     r8d, edi                ; original n
    xor     r9d, r9d                ; digit sum = 0
    mov     r10d, 1                 ; digit product = 1

.loop:
    test    eax, eax
    jz      .check
    xor     edx, edx
    mov     ecx, 10
    div     ecx                     ; edx = digit
    add     r9d, edx
    imul    r10d, edx
    jmp     .loop

.check:
    mov     ecx, r9d
    add     ecx, r10d               ; divisor = sum + product
    test    ecx, ecx
    jz      .false
    mov     eax, r8d
    xor     edx, edx
    div     ecx
    test    edx, edx
    jz      .true

.false:
    xor     eax, eax
    ret

.true:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
