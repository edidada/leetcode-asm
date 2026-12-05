; LeetCode 728. Self Dividing Numbers
; int *selfDividingNumbers(int left, int right, int *returnSize)
; 逐个检查数字的每一位，收集所有自除数。
;
; System V AMD64 ABI: edi = left, esi = right, rdx = returnSize

default rel

section .bss
align 4
self_dividing_result:
    resd 10000

section .text
global selfDividingNumbers
selfDividingNumbers:
    push    rbx
    push    r12
    mov     rbx, rdx                ; returnSize
    lea     r8, [rel self_dividing_result]
    xor     r11d, r11d              ; result count
    mov     ecx, edi                ; current number

.number_loop:
    cmp     ecx, esi
    jg      .done
    mov     r9d, ecx                ; temp

.digit_loop:
    mov     eax, r9d
    xor     edx, edx
    mov     r10d, 10
    div     r10d
    mov     r12d, eax               ; remaining digits
    mov     r10d, edx               ; digit
    test    r10d, r10d
    jz      .not_self

    mov     eax, ecx
    xor     edx, edx
    div     r10d
    test    edx, edx
    jnz     .not_self

    mov     r9d, r12d
    test    r9d, r9d
    jnz     .digit_loop

    mov     dword [r8 + r11*4], ecx
    inc     r11d

.not_self:
    inc     ecx
    jmp     .number_loop

.done:
    mov     dword [rbx], r11d
    mov     rax, r8
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
