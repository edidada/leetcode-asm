; LeetCode 507. Perfect Number
; bool checkPerfectNumber(int num)
; 枚举到 sqrt(num)，累加所有真因子。
;
; System V AMD64 ABI: edi = num, 返回值 al

default rel

section .text
global checkPerfectNumber
checkPerfectNumber:
    cmp     edi, 1
    jle     .false
    mov     r8d, edi                ; num
    mov     r10d, 1                 ; sum
    mov     ecx, 2                  ; divisor

.loop:
    mov     r9d, ecx
    imul    r9d, ecx
    cmp     r9d, r8d
    jg      .check

    mov     eax, r8d
    xor     edx, edx
    div     ecx
    test    edx, edx
    jnz     .next

    add     r10d, ecx
    cmp     eax, ecx
    je      .next
    add     r10d, eax

.next:
    inc     ecx
    jmp     .loop

.check:
    cmp     r10d, r8d
    sete    al
    movzx   eax, al
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
